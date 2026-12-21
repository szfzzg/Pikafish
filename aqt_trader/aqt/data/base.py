"""行情数据源抽象接口。"""
from __future__ import annotations

from abc import ABC, abstractmethod
from datetime import datetime
from typing import Optional

from ..models import Bar


class DataSource(ABC):
    @abstractmethod
    def get_bars(self, symbol: str, start: datetime, end: datetime, freq: str = "1d") -> list[Bar]:
        """获取历史 K 线（按时间升序）。"""

    @abstractmethod
    def get_quote(self, symbol: str) -> Optional[Bar]:
        """获取实时行情快照（模拟盘/实盘信号用）。停牌可返回 None。"""
