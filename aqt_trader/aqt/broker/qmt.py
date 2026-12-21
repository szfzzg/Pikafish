"""中金财富 QMT（迅投 miniQMT / 极简模式）实盘适配器。

前提（详见 README）：
1. 向中金财富申请开通「量化交易权限」并签署程序化交易相关协议；
2. 安装并登录「中金财富 QMT 极速策略交易终端」，勾选「极简模式」；
3. xtquant 由 QMT 终端自带（位于安装目录），本模块延迟导入，未安装时不影响回测/模拟盘。

实盘下单接口：XtQuantTrader.order_stock(...)，返回券商委托编号。
"""
from __future__ import annotations

import time
from typing import Optional

from .. import rules
from ..models import Account, Order, OrderStatus, OrderType, Position, Side
from .base import Broker


class QmtBroker(Broker):
    name = "qmt"

    def __init__(
        self,
        userdata_path: str,
        account_id: str,
        session_id: Optional[int] = None,
        strategy_name: str = "aqt",
        account_type: str = "STOCK",
    ):
        if not userdata_path:
            raise ValueError("qmt.userdata_path 未配置（QMT 极简模式的 userdata_mini 目录）")
        if not account_id:
            raise ValueError("qmt.account_id 未配置（资金账号）")
        self.userdata_path = userdata_path
        self.account_id = str(account_id)
        self.session_id = int(session_id) if session_id else int(time.time()) % 1000000
        self.strategy_name = strategy_name
        self.account_type = account_type

        self.trader = None
        self.xaccount = None
        self._xtconstant = None
        self._status_map: dict[int, OrderStatus] = {}
        self._pending_local: dict[str, Order] = {}   # 本地 order_id -> Order
        self._broker_ids: dict[str, int] = {}        # 本地 order_id -> 券商委托号
        self._account_cache = Account()
        self.orders: list[Order] = []
        self.connected = False

    # ------------------------------------------------------------------ 连接
    def connect(self) -> None:
        try:
            from xtquant import xtconstant
            from xtquant.xttrader import XtQuantTrader
            from xtquant.xttype import StockAccount
        except ImportError as e:  # pragma: no cover - 依赖外部终端
            raise RuntimeError(
                "未找到 xtquant。请在已安装的中金财富 QMT 终端环境中运行，"
                "或把 QMT 安装目录下的 xtquant 加入 PYTHONPATH。"
            ) from e

        self._xtconstant = xtconstant
        xt = xtconstant
        self._status_map = {
            getattr(xt, "ORDER_UNREPORTED", 48): OrderStatus.SUBMITTED,
            getattr(xt, "ORDER_WAIT_REPORTING", 49): OrderStatus.SUBMITTED,
            getattr(xt, "ORDER_REPORTED", 50): OrderStatus.SUBMITTED,
            getattr(xt, "ORDER_REPORTED_CANCEL", 51): OrderStatus.SUBMITTED,
            getattr(xt, "ORDER_PARTSUCC_CANCEL", 52): OrderStatus.PARTIAL,
            getattr(xt, "ORDER_PART_CANCEL", 53): OrderStatus.CANCELLED,
            getattr(xt, "ORDER_CANCELED", 54): OrderStatus.CANCELLED,
            getattr(xt, "ORDER_PART_SUCC", 55): OrderStatus.PARTIAL,
            getattr(xt, "ORDER_SUCCEEDED", 56): OrderStatus.FILLED,
            getattr(xt, "ORDER_JUNK", 57): OrderStatus.REJECTED,
        }

        self.trader = XtQuantTrader(self.userdata_path, self.session_id)
        self.trader.start()
        ret = self.trader.connect()
        if ret != 0:
            raise RuntimeError(
                f"QMT 连接失败 (code={ret})：请确认 QMT 终端已登录并开启极简模式，"
                f"userdata_path={self.userdata_path}"
            )
        self.xaccount = StockAccount(self.account_id, self.account_type)
        ret = self.trader.subscribe(self.xaccount)
        if ret != 0:
            raise RuntimeError(f"QMT 账户订阅失败 (code={ret})：请检查资金账号 {self.account_id}")
        self.connected = True
        self._refresh_account()

    def disconnect(self) -> None:
        if self.trader is not None:
            try:
                self.trader.stop()
            except Exception:
                pass
        self.connected = False

    # ------------------------------------------------------------------ 委托
    def submit_order(self, order: Order) -> Order:
        if not self.connected:
            order.status = OrderStatus.REJECTED
            order.reason = "QMT 未连接"
            return order
        xt = self._xtconstant
        order_type = xt.STOCK_BUY if order.side == Side.BUY else xt.STOCK_SELL
        if order.order_type == OrderType.MARKET:
            price_type = getattr(xt, "LATEST_PRICE", xt.FIX_PRICE)
            price = 0.0
        else:
            if order.price is None:
                order.status = OrderStatus.REJECTED
                order.reason = "限价单缺少委托价"
                return order
            price_type = xt.FIX_PRICE
            price = float(order.price)

        order.created_at = order.created_at or time.strftime("%Y-%m-%d %H:%M:%S")
        remark = (order.reason or "aqt")[:24]
        try:
            broker_id = self.trader.order_stock(
                self.xaccount, order.symbol, order_type, int(order.qty),
                price_type, price, self.strategy_name, remark,
            )
        except Exception as e:  # pragma: no cover
            order.status = OrderStatus.REJECTED
            order.reason = f"QMT 下单异常: {e}"
            self.orders.append(order)
            return order

        if broker_id is None or broker_id < 0:
            order.status = OrderStatus.REJECTED
            order.reason = "QMT 下单被拒绝（资金/持仓/价格/权限等原因）"
            self.orders.append(order)
            return order

        order.broker_order_id = str(broker_id)
        order.status = OrderStatus.SUBMITTED
        self.orders.append(order)
        self._pending_local[order.order_id] = order
        self._broker_ids[order.order_id] = int(broker_id)
        return order

    def cancel_order(self, order_id: str) -> bool:
        if not self.connected:
            return False
        broker_id = self._broker_ids.get(order_id)
        if broker_id is None:
            return False
        try:
            ret = self.trader.cancel_order_stock(self.xaccount, broker_id)
        except Exception:
            return False
        return ret == 0

    # ------------------------------------------------------------------ 同步
    def poll(self) -> None:
        if not self.connected:
            return
        try:
            xt_orders = self.trader.query_stock_orders(self.xaccount, False) or []
        except Exception:
            xt_orders = []
        by_id = {int(getattr(o, "order_id", -1)): o for o in xt_orders}
        for local_id, order in list(self._pending_local.items()):
            broker_id = self._broker_ids.get(local_id)
            xo = by_id.get(broker_id)
            if xo is None:
                continue
            status_code = int(getattr(xo, "order_status", 0))
            order.status = self._status_map.get(status_code, order.status)
            order.filled_qty = int(getattr(xo, "traded_volume", order.filled_qty) or 0)
            traded_price = float(getattr(xo, "traded_price", 0.0) or 0.0)
            if traded_price > 0:
                order.avg_fill_price = traded_price
            order.updated_at = time.strftime("%Y-%m-%d %H:%M:%S")
            if order.status in (OrderStatus.FILLED, OrderStatus.CANCELLED, OrderStatus.REJECTED):
                self._pending_local.pop(local_id, None)
        self._refresh_account()

    def _refresh_account(self) -> None:
        acc = Account()
        try:
            asset = self.trader.query_stock_asset(self.xaccount)
            if asset is not None:
                acc.cash = float(getattr(asset, "cash", 0.0) or 0.0)
                acc.frozen_cash = float(getattr(asset, "frozen_cash", 0.0) or 0.0)
            positions = self.trader.query_stock_positions(self.xaccount) or []
        except Exception:
            positions = []
        for p in positions:
            sym = rules.normalize_symbol(str(getattr(p, "stock_code", "")))
            qty = int(getattr(p, "volume", 0) or 0)
            if not sym or qty <= 0:
                continue
            market_value = float(getattr(p, "market_value", 0.0) or 0.0)
            acc.positions[sym] = Position(
                symbol=sym,
                qty=qty,
                available_qty=int(getattr(p, "can_use_volume", 0) or 0),
                avg_cost=float(getattr(p, "open_price", 0.0) or 0.0),
                last_price=(market_value / qty) if qty else 0.0,
            )
        self._account_cache = acc

    def get_account(self) -> Account:
        return self._account_cache

    def get_positions(self) -> dict[str, Position]:
        return self._account_cache.positions

    def get_orders(self) -> list[Order]:
        return list(self.orders)
