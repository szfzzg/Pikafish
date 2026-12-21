"""策略基类。新增策略只需继承 Strategy 并实现 on_bar。"""
from __future__ import annotations

from abc import ABC, abstractmethod
from typing import Optional

from ..context import StrategyContext
from ..models import Bar


class Strategy(ABC):
    name: str = "base"
    default_params: dict = {}

    def __init__(self, params: Optional[dict] = None):
        self.params = {**self.default_params, **(params or {})}

    def on_start(self, ctx: StrategyContext) -> None:
        """启动时调用一次。"""

    @abstractmethod
    def on_bar(self, ctx: StrategyContext, bar: Bar) -> None:
        """收到一根 K 线 / 一次行情快照时调用。"""

    def on_stop(self, ctx: StrategyContext) -> None:
        """停止时调用一次（可用于打印状态）。"""
