"""事前风控：仓位/单笔金额/频率/当日亏损/黑名单/紧急停止开关。"""
from __future__ import annotations

import os
from collections import deque
from dataclasses import dataclass, field
from datetime import datetime, timedelta
from typing import Optional

from . import rules
from .models import Account, Order, Side


@dataclass
class RiskConfig:
    max_position_pct: float = 0.30
    max_total_position_pct: float = 0.95
    max_order_value: float = 200_000.0
    max_orders_per_minute: int = 10
    daily_loss_limit_pct: float = 0.05
    min_cash_reserve: float = 1000.0
    blacklist: list[str] = field(default_factory=list)
    kill_switch_file: str = "STOP_TRADING"

    @classmethod
    def from_dict(cls, d: Optional[dict]) -> "RiskConfig":
        d = d or {}
        known = {f for f in cls.__dataclass_fields__}  # type: ignore[attr-defined]
        return cls(**{k: v for k, v in d.items() if k in known})


class RiskManager:
    def __init__(self, cfg: RiskConfig, state_dir: str = "."):
        self.cfg = cfg
        self.state_dir = state_dir
        self._blacklist = {rules.normalize_symbol(s) for s in cfg.blacklist}
        self._order_times: deque[datetime] = deque()
        self._day = None
        self._day_start_equity: Optional[float] = None

    def _roll(self, dt: datetime, equity: float) -> None:
        d = dt.date()
        if self._day != d:
            self._day = d
            self._day_start_equity = equity

    def kill_switch_active(self) -> bool:
        return os.path.exists(os.path.join(self.state_dir, self.cfg.kill_switch_file))

    def daily_pnl_pct(self, equity: float) -> float:
        if not self._day_start_equity:
            return 0.0
        return equity / self._day_start_equity - 1.0

    def check(self, order: Order, account: Account, price: float, dt: datetime) -> tuple[bool, str]:
        """返回 (是否允许, 拒绝原因)。卖出（减仓）只受黑名单/频率/紧急停止约束。"""
        equity = account.equity()
        self._roll(dt, equity)

        if self.kill_switch_active():
            return False, f"紧急停止开关已触发（存在 {self.cfg.kill_switch_file}）"
        if order.symbol in self._blacklist:
            return False, "标的在黑名单中"

        cutoff = dt - timedelta(minutes=1)
        while self._order_times and self._order_times[0] < cutoff:
            self._order_times.popleft()
        if len(self._order_times) >= self.cfg.max_orders_per_minute:
            return False, f"下单频率超限（每分钟最多 {self.cfg.max_orders_per_minute} 笔）"

        if order.side == Side.BUY:
            if (
                self.cfg.daily_loss_limit_pct > 0
                and self._day_start_equity
                and equity <= self._day_start_equity * (1 - self.cfg.daily_loss_limit_pct)
            ):
                return False, (
                    f"触发当日亏损上限（{self.daily_pnl_pct(equity):.2%}），禁止开仓"
                )
            value = price * order.qty
            if value > self.cfg.max_order_value + 1e-6:
                return False, f"单笔金额 {value:.2f} 超过上限 {self.cfg.max_order_value:.2f}"
            if equity > 0:
                pos = account.positions.get(order.symbol)
                cur_val = pos.market_value if pos else 0.0
                if (cur_val + value) / equity > self.cfg.max_position_pct + 1e-9:
                    return False, (
                        f"单票仓位将达 {(cur_val + value) / equity:.2%}，超过上限 {self.cfg.max_position_pct:.0%}"
                    )
                if (account.market_value() + value) / equity > self.cfg.max_total_position_pct + 1e-9:
                    return False, f"总仓位超过上限 {self.cfg.max_total_position_pct:.0%}"
            if account.available_cash() - value < self.cfg.min_cash_reserve:
                return False, f"下单后现金将低于保留金 {self.cfg.min_cash_reserve:.2f}"

        self._order_times.append(dt)
        return True, ""
