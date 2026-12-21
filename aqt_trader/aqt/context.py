"""策略上下文：策略通过它读行情/账户并下单，回测、模拟盘、实盘共用同一套 API。"""
from __future__ import annotations

import logging
from collections import deque
from datetime import datetime
from typing import Optional

from . import rules
from .broker.base import Broker
from .models import Account, Bar, Order, OrderStatus, OrderType, Side
from .risk import RiskManager


class StrategyContext:
    def __init__(
        self,
        broker: Broker,
        symbols: list[str],
        history: dict[str, deque],
        risk: Optional[RiskManager] = None,
        logger: Optional[logging.Logger] = None,
    ):
        self.broker = broker
        self.symbols = [rules.normalize_symbol(s) for s in symbols]
        self.history = history
        self.risk = risk
        self.now: datetime = datetime.now()
        self.logger = logger or logging.getLogger("aqt.strategy")
        self.submitted: list[Order] = []

    # ------------------------------------------------------------------ 账户
    @property
    def account(self) -> Account:
        return self.broker.get_account()

    @property
    def cash(self) -> float:
        return self.account.available_cash()

    @property
    def equity(self) -> float:
        return self.account.equity()

    def position(self, symbol: str):
        return self.account.positions.get(rules.normalize_symbol(symbol))

    def position_qty(self, symbol: str) -> int:
        pos = self.position(symbol)
        return pos.qty if pos else 0

    def available_qty(self, symbol: str) -> int:
        pos = self.position(symbol)
        return pos.available_qty if pos else 0

    # ------------------------------------------------------------------ 行情
    def history_bars(self, symbol: str, n: int = 60) -> list[Bar]:
        sym = rules.normalize_symbol(symbol)
        bars = self.history.get(sym)
        return list(bars)[-n:] if bars else []

    def last_price(self, symbol: str) -> float:
        sym = rules.normalize_symbol(symbol)
        bars = self.history.get(sym)
        if bars:
            return bars[-1].close
        pos = self.position(sym)
        return pos.last_price if pos else 0.0

    # ------------------------------------------------------------------ 下单
    def buy(self, symbol: str, qty: int, price: Optional[float] = None, reason: str = "") -> Optional[Order]:
        return self._submit(Side.BUY, symbol, qty, price, reason)

    def sell(self, symbol: str, qty: int, price: Optional[float] = None, reason: str = "") -> Optional[Order]:
        return self._submit(Side.SELL, symbol, qty, price, reason)

    def order_target_percent(
        self, symbol: str, pct: float, price: Optional[float] = None, reason: str = ""
    ) -> Optional[Order]:
        """调仓到目标仓位比例（占总资产）。pct<=0 表示清仓。"""
        sym = rules.normalize_symbol(symbol)
        px = price or self.last_price(sym)
        if not px or px <= 0:
            return None
        diff_value = self.equity * pct - self.position_qty(sym) * px
        if diff_value > 0:
            qty = int(diff_value / px / rules.LOT_SIZE) * rules.LOT_SIZE
            if qty <= 0:
                return None
            return self.buy(sym, qty, price=price, reason=reason)
        if diff_value < 0:
            avail = self.available_qty(sym)
            if pct <= 0:
                qty = avail
            else:
                qty = min(int(abs(diff_value) / px / rules.LOT_SIZE) * rules.LOT_SIZE, avail)
            if qty <= 0:
                return None
            return self.sell(sym, qty, price=price, reason=reason)
        return None

    def cancel_all(self, symbol: Optional[str] = None) -> None:
        cancel_all = getattr(self.broker, "cancel_all", None)
        if callable(cancel_all):
            cancel_all(symbol)

    def _submit(
        self, side: Side, symbol: str, qty: int, price: Optional[float], reason: str
    ) -> Optional[Order]:
        sym = rules.normalize_symbol(symbol)
        order = Order(
            symbol=sym,
            side=side,
            qty=int(qty),
            price=float(price) if price is not None else None,
            order_type=OrderType.LIMIT if price is not None else OrderType.MARKET,
            created_at=self.now,
            reason=reason,
        )
        if self.risk is not None:
            ref_price = price or self.last_price(sym)
            if ref_price and ref_price > 0:
                ok, msg = self.risk.check(order, self.account, ref_price, self.now)
                if not ok:
                    order.status = OrderStatus.REJECTED
                    order.reason = f"风控拒绝: {msg}"
                    self.submitted.append(order)
                    self.logger.warning("[风控] %s %s %s %d 被拒绝: %s", self.now, side.value, sym, qty, msg)
                    return order
        result = self.broker.submit_order(order)
        self.submitted.append(result)
        self.logger.info(
            "[委托] %s %s %s %d @ %s -> %s %s",
            self.now, side.value, sym, qty,
            price if price is not None else "MARKET",
            result.status.value, result.reason,
        )
        return result

    def log(self, msg: str, *args) -> None:
        self.logger.info("[策略] " + msg, *args)
