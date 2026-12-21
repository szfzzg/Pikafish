"""双均线策略：短均线上穿长均线买入，下穿卖出。"""
from __future__ import annotations

from ..context import StrategyContext
from ..models import Bar
from .base import Strategy


class DualMaStrategy(Strategy):
    name = "dual_ma"
    default_params = {
        "short": 5,
        "long": 20,
        "position_pct": 0.25,  # 买入目标仓位（占总资产）
    }

    def on_bar(self, ctx: StrategyContext, bar: Bar) -> None:
        short_n = int(self.params["short"])
        long_n = int(self.params["long"])
        if short_n <= 0 or long_n <= short_n:
            raise ValueError("参数要求 0 < short < long")
        closes = [b.close for b in ctx.history_bars(bar.symbol, long_n + 1)]
        if len(closes) < long_n + 1:
            return

        prev_short = sum(closes[-short_n - 1:-1]) / short_n
        prev_long = sum(closes[-long_n - 1:-1]) / long_n
        cur_short = sum(closes[-short_n:]) / short_n
        cur_long = sum(closes[-long_n:]) / long_n

        holding = ctx.position_qty(bar.symbol)
        if prev_short <= prev_long and cur_short > cur_long:
            if holding == 0:
                ctx.order_target_percent(bar.symbol, float(self.params["position_pct"]), reason="MA金叉")
        elif prev_short >= prev_long and cur_short < cur_long:
            if holding > 0:
                ctx.sell(bar.symbol, ctx.available_qty(bar.symbol), reason="MA死叉")
