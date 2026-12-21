"""券商适配器抽象接口。新增券商（如 PTrade、其他 QMT 渠道）只需实现本接口。"""
from __future__ import annotations

from abc import ABC, abstractmethod
from typing import Optional

from ..models import Account, Bar, Order, Position


class Broker(ABC):
    name: str = "base"

    @abstractmethod
    def connect(self) -> None:
        """建立连接/登录。"""

    def disconnect(self) -> None:
        """断开连接。"""

    @abstractmethod
    def get_account(self) -> Account:
        """返回账户快照（现金、持仓、市值）。"""

    @abstractmethod
    def get_positions(self) -> dict[str, Position]:
        """返回 {symbol: Position}。"""

    @abstractmethod
    def submit_order(self, order: Order) -> Order:
        """提交委托。返回带 order_id / status / reason 的 Order。"""

    @abstractmethod
    def cancel_order(self, order_id: str) -> bool:
        """撤单。"""

    def on_bar(self, bar: Bar) -> None:
        """行情推送。模拟盘用于撮合与盯市，实盘可忽略。"""

    def poll(self) -> None:
        """轮询委托/成交回报并同步账户。"""

    def get_orders(self) -> list[Order]:
        return []
