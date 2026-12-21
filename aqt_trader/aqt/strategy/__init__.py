"""策略注册表。"""
from __future__ import annotations

from typing import Optional

from .base import Strategy
from .dual_ma import DualMaStrategy
from .grid import GridStrategy

STRATEGIES: dict[str, type[Strategy]] = {
    DualMaStrategy.name: DualMaStrategy,
    GridStrategy.name: GridStrategy,
}


def create_strategy(name: str, params: Optional[dict] = None) -> Strategy:
    key = (name or "").strip().lower()
    if key not in STRATEGIES:
        raise ValueError(f"未知策略: {name}（可选: {', '.join(STRATEGIES)}）")
    return STRATEGIES[key](params or {})


__all__ = ["Strategy", "DualMaStrategy", "GridStrategy", "STRATEGIES", "create_strategy"]
