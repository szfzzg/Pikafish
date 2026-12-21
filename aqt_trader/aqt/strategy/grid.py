"""网格策略：以首根 K 线收盘价为锚点，每下跌一格买入固定金额，反弹到止盈位全部卖出。"""
from __future__ import annotations

from .. import rules
from ..context import StrategyContext
from ..models import Bar
from .base import Strategy


class GridStrategy(Strategy):
    name = "grid"
    default_params = {
        "grid_pct": 0.03,         # 网格间距
        "order_value": 10000.0,   # 每格买入金额
        "max_levels": 3,          # 最大加仓次数
        "take_profit_pct": 0.06,  # 相对持仓成本的止盈幅度
    }

    def __init__(self, params=None):
        super().__init__(params)
        self.anchor: dict[str, float] = {}
        self.levels: dict[str, int] = {}

    def on_start(self, ctx: StrategyContext) -> None:
        self.anchor.clear()
        self.levels.clear()

    def on_bar(self, ctx: StrategyContext, bar: Bar) -> None:
        sym = bar.symbol
        px = bar.close
        anchor = self.anchor.setdefault(sym, px)
        level = self.levels.get(sym, 0)
        grid_pct = float(self.params["grid_pct"])
        max_levels = int(self.params["max_levels"])

        pos = ctx.position(sym)
        # 止盈：清仓并重置网格
        if pos and pos.qty > 0:
            take_profit = pos.avg_cost * (1 + float(self.params["take_profit_pct"]))
            if px >= take_profit:
                avail = ctx.available_qty(sym)
                if avail > 0:
                    ctx.sell(sym, avail, reason="网格止盈")
                self.anchor[sym] = px
                self.levels[sym] = 0
                return

        # 下跌加仓
        next_buy_price = anchor * (1 - grid_pct * (level + 1))
        if level < max_levels and px <= next_buy_price:
            qty = int(float(self.params["order_value"]) / px / rules.LOT_SIZE) * rules.LOT_SIZE
            if qty >= rules.LOT_SIZE:
                order = ctx.buy(sym, qty, reason=f"网格第{level + 1}格")
                if order is not None and order.status.value in ("SUBMITTED", "FILLED", "PARTIAL"):
                    self.levels[sym] = level + 1
