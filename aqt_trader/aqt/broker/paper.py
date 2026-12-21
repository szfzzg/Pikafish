"""模拟盘券商：本地撮合，遵循 A 股 T+1、整手、涨跌停、佣金/印花税规则。

两种成交模式：
- fill_on_submit=True ：模拟实盘。策略看到当前行情后下单，立即按当前价撮合，未成交则挂单等待后续行情。
- fill_on_submit=False：回测模式。信号在 bar 收盘产生，下一根 bar 开盘撮合（避免未来函数）。
"""
from __future__ import annotations

import itertools
from datetime import datetime
from typing import Optional

from .. import rules
from ..models import Account, Bar, Order, OrderStatus, OrderType, Position, Side
from .base import Broker


class PaperBroker(Broker):
    name = "paper"

    def __init__(
        self,
        cash: float = 1_000_000.0,
        fill_on_submit: bool = False,
        slippage_bps: float = 2.0,
        commission_rate: float = 0.00025,
        min_commission: float = 5.0,
        stamp_tax_rate: float = 0.0005,
        transfer_fee_rate: float = 0.00001,
        is_st: bool = False,
    ):
        self.account = Account(cash=float(cash))
        self.initial_cash = float(cash)
        self.fill_on_submit = fill_on_submit
        self.slippage_bps = slippage_bps
        self.commission_rate = commission_rate
        self.min_commission = min_commission
        self.stamp_tax_rate = stamp_tax_rate
        self.transfer_fee_rate = transfer_fee_rate
        self.is_st = is_st

        self._seq = itertools.count(1)
        self._pending: dict[str, Order] = {}
        self._frozen_for_order: dict[str, float] = {}
        self._bars: dict[str, Bar] = {}
        self._last_close: dict[str, float] = {}
        self._today_buy: dict[str, int] = {}
        self._frozen_qty: dict[str, int] = {}  # order_id -> 卖出挂单冻结的可卖股数
        self._current_date = None
        self.orders: list[Order] = []
        self.trades: list[dict] = []

    # ------------------------------------------------------------------ 连接
    def connect(self) -> None:
        return None

    def disconnect(self) -> None:
        return None

    # ------------------------------------------------------------------ 内部
    def _fee(self, side: Side, amount: float) -> float:
        return rules.calc_fee(
            side, amount, self.commission_rate, self.min_commission,
            self.stamp_tax_rate, self.transfer_fee_rate,
        )

    def _roll_day(self, dt: datetime) -> None:
        """跨交易日结算 T+1：昨日买入变为可卖。"""
        d = dt.date()
        if self._current_date is None:
            self._current_date = d
            return
        if d != self._current_date:
            for sym, qty in self._today_buy.items():
                pos = self.account.positions.get(sym)
                if pos:
                    pos.available_qty += qty
            self._today_buy.clear()
            self._current_date = d

    def _release_frozen(self, order: Order) -> None:
        frozen = self._frozen_for_order.pop(order.order_id, 0.0)
        if frozen:
            self.account.frozen_cash = max(0.0, self.account.frozen_cash - frozen)

    def _release_frozen_qty(self, order: Order) -> None:
        self._frozen_qty.pop(order.order_id, None)

    def _free_qty(self, symbol: str) -> int:
        pos = self.account.positions.get(symbol)
        if pos is None:
            return 0
        frozen = sum(
            self._frozen_qty.get(oid, 0)
            for oid, o in self._pending.items()
            if o.symbol == symbol
        )
        return max(0, pos.available_qty - frozen)

    def _reject(self, order: Order, reason: str) -> Order:
        self._pending.pop(order.order_id, None)
        self._release_frozen(order)
        self._release_frozen_qty(order)
        order.status = OrderStatus.REJECTED
        order.reason = reason
        order.updated_at = order.updated_at or datetime.now()
        if not any(o is order for o in self.orders):
            self.orders.append(order)
        return order

    # ------------------------------------------------------------------ 行情/撮合
    def on_bar(self, bar: Bar) -> None:
        self._roll_day(bar.dt)
        sym = bar.symbol
        if bar.prev_close is None:
            bar.prev_close = self._last_close.get(sym)
        self._bars[sym] = bar
        pos = self.account.positions.get(sym)
        if pos:
            pos.last_price = bar.close
        self._last_close[sym] = bar.close
        if not self.fill_on_submit:
            for order in list(self._pending.values()):
                if order.symbol == sym:
                    self._try_match(order, bar)

    def _try_match(self, order: Order, bar: Bar) -> None:
        sym = order.symbol
        prev_close = bar.prev_close
        up = rules.limit_up_price(prev_close, sym, self.is_st) if prev_close else None
        down = rules.limit_down_price(prev_close, sym, self.is_st) if prev_close else None
        is_buy = order.side == Side.BUY
        eps = 1e-6

        # 一字板：全天封死涨停/跌停，无法成交
        if up is not None and bar.open >= up - eps and bar.low >= up - eps:
            if is_buy and (order.order_type == OrderType.MARKET or (order.price or 0) >= up - eps):
                self._reject(order, "一字涨停无法买入")
                return
        if down is not None and bar.open <= down + eps and bar.high <= down + eps:
            if not is_buy and (order.order_type == OrderType.MARKET or (order.price or 0) <= down + eps):
                self._reject(order, "一字跌停无法卖出")
                return

        ref = bar.close if self.fill_on_submit else bar.open
        slip = self.slippage_bps / 10000.0

        if order.order_type == OrderType.MARKET:
            price = ref * (1 + slip) if is_buy else ref * (1 - slip)
            if is_buy and up is not None:
                price = min(price, up)
            if not is_buy and down is not None:
                price = max(price, down)
            fill_price = rules.round_price(price)
        else:
            lp = order.price
            if lp is None:
                self._reject(order, "限价单缺少委托价")
                return
            if is_buy:
                if ref <= lp:
                    fill_price = ref
                elif bar.low <= lp:
                    fill_price = lp
                else:
                    return  # 未触及，继续挂单
            else:
                if ref >= lp:
                    fill_price = ref
                elif bar.high >= lp:
                    fill_price = lp
                else:
                    return

        self._fill(order, fill_price, bar.dt)

    def _fill(self, order: Order, price: float, dt: datetime) -> None:
        sym = order.symbol
        qty = order.qty
        amount = price * qty
        fee = self._fee(order.side, amount)
        pos = self.account.positions.get(sym)

        if order.side == Side.BUY:
            frozen = self._frozen_for_order.get(order.order_id, 0.0)
            free_cash = self.account.cash - (self.account.frozen_cash - frozen)
            if free_cash + 1e-6 < amount + fee:
                self._reject(order, f"成交时资金不足: 需要 {amount + fee:.2f}, 可用 {free_cash:.2f}")
                return
            self.account.cash -= amount + fee
            self._release_frozen(order)
            if pos is None:
                pos = Position(symbol=sym)
                self.account.positions[sym] = pos
            total_cost = pos.avg_cost * pos.qty + amount + fee
            pos.qty += qty
            pos.avg_cost = total_cost / pos.qty
            pos.last_price = price
            self._today_buy[sym] = self._today_buy.get(sym, 0) + qty
            realized = 0.0
        else:
            if pos is None or pos.available_qty < qty:
                self._reject(order, "可卖数量不足（T+1）")
                return
            self._release_frozen_qty(order)
            self.account.cash += amount - fee
            realized = (price - pos.avg_cost) * qty - fee
            self.account.realized_pnl += realized
            pos.qty -= qty
            pos.available_qty -= qty
            pos.last_price = price
            if pos.qty <= 0:
                self.account.positions.pop(sym, None)

        order.filled_qty = qty
        order.avg_fill_price = price
        order.fee = fee
        order.status = OrderStatus.FILLED
        order.updated_at = dt
        self._pending.pop(order.order_id, None)
        self.trades.append({
            "dt": dt.isoformat(),
            "symbol": sym,
            "side": order.side.value,
            "qty": qty,
            "price": price,
            "amount": round(amount, 2),
            "fee": fee,
            "realized_pnl": round(realized, 2),
            "order_id": order.order_id,
            "reason": order.reason,
        })

    # ------------------------------------------------------------------ 委托
    def submit_order(self, order: Order) -> Order:
        order.order_id = order.order_id or f"P{next(self._seq):06d}"
        order.created_at = order.created_at or datetime.now()
        sym = order.symbol
        bar = self._bars.get(sym)
        pos = self.account.positions.get(sym)
        ref_price = order.price or (bar.close if bar else (pos.last_price if pos else 0.0))
        if not ref_price or ref_price <= 0:
            return self._reject(order, "无有效参考价格")
        if order.price is None:
            order.order_type = OrderType.MARKET  # 未指定价格视为市价单

        ok, msg = rules.validate_qty(order.side, order.qty, pos.available_qty if pos else 0)
        if not ok:
            return self._reject(order, msg)

        prev_close = bar.prev_close if bar else self._last_close.get(sym)
        if prev_close:
            up = rules.limit_up_price(prev_close, sym, self.is_st)
            down = rules.limit_down_price(prev_close, sym, self.is_st)
            if order.order_type == OrderType.LIMIT and order.price is not None:
                if not (down - 1e-6 <= order.price <= up + 1e-6):
                    return self._reject(order, f"委托价 {order.price} 超出涨跌停区间 [{down}, {up}]")

        if order.side == Side.BUY:
            slip = self.slippage_bps / 10000.0
            est_amount = ref_price * (1 + slip) * order.qty
            need = est_amount + self._fee(Side.BUY, est_amount)
            if self.account.available_cash() + 1e-6 < need:
                return self._reject(
                    order, f"可用资金不足: 需要 {need:.2f}, 可用 {self.account.available_cash():.2f}"
                )
            self.account.frozen_cash += need
            self._frozen_for_order[order.order_id] = need
        else:
            free = self._free_qty(sym)
            if pos is None or free < order.qty:
                return self._reject(order, f"可卖数量不足（T+1）: 可卖 {free}, 委托 {order.qty}")
            self._frozen_qty[order.order_id] = order.qty

        order.status = OrderStatus.SUBMITTED
        self.orders.append(order)
        self._pending[order.order_id] = order
        if self.fill_on_submit and bar is not None:
            self._try_match(order, bar)
        return order

    def cancel_order(self, order_id: str) -> bool:
        order = self._pending.pop(order_id, None)
        if order is None:
            return False
        self._release_frozen(order)
        self._release_frozen_qty(order)
        order.status = OrderStatus.CANCELLED
        order.updated_at = datetime.now()
        return True

    def cancel_all(self, symbol: Optional[str] = None) -> None:
        for oid, o in list(self._pending.items()):
            if symbol is None or o.symbol == symbol:
                self.cancel_order(oid)

    # ------------------------------------------------------------------ 查询
    def get_account(self) -> Account:
        return self.account

    def get_positions(self) -> dict[str, Position]:
        return self.account.positions

    def get_orders(self) -> list[Order]:
        return list(self.orders)
