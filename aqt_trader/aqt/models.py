"""核心数据模型。"""
from __future__ import annotations

from dataclasses import dataclass, field
from datetime import datetime
from enum import Enum
from typing import Optional


class Side(str, Enum):
    BUY = "BUY"
    SELL = "SELL"


class OrderType(str, Enum):
    LIMIT = "LIMIT"
    MARKET = "MARKET"


class OrderStatus(str, Enum):
    PENDING = "PENDING"
    SUBMITTED = "SUBMITTED"
    PARTIAL = "PARTIAL"
    FILLED = "FILLED"
    CANCELLED = "CANCELLED"
    REJECTED = "REJECTED"


@dataclass
class Bar:
    """K线/行情快照。symbol 统一为 600519.SH 格式。"""

    symbol: str
    dt: datetime
    open: float
    high: float
    low: float
    close: float
    volume: float = 0.0
    amount: float = 0.0
    prev_close: Optional[float] = None


@dataclass
class Order:
    symbol: str
    side: Side
    qty: int
    price: Optional[float] = None
    order_type: OrderType = OrderType.LIMIT
    order_id: str = ""
    status: OrderStatus = OrderStatus.PENDING
    filled_qty: int = 0
    avg_fill_price: float = 0.0
    fee: float = 0.0
    created_at: Optional[datetime] = None
    updated_at: Optional[datetime] = None
    reason: str = ""
    broker_order_id: str = ""


@dataclass
class Position:
    symbol: str
    qty: int = 0
    available_qty: int = 0  # T+1 后可卖数量
    avg_cost: float = 0.0
    last_price: float = 0.0

    @property
    def market_value(self) -> float:
        return self.qty * (self.last_price or self.avg_cost)

    @property
    def unrealized_pnl(self) -> float:
        return (self.last_price - self.avg_cost) * self.qty if self.last_price else 0.0


@dataclass
class Account:
    cash: float = 0.0
    frozen_cash: float = 0.0
    realized_pnl: float = 0.0
    positions: dict[str, Position] = field(default_factory=dict)

    def available_cash(self) -> float:
        return self.cash - self.frozen_cash

    def market_value(self) -> float:
        return sum(p.market_value for p in self.positions.values())

    def equity(self) -> float:
        return self.cash + self.market_value()

    def to_dict(self) -> dict:
        return {
            "cash": round(self.cash, 2),
            "frozen_cash": round(self.frozen_cash, 2),
            "available_cash": round(self.available_cash(), 2),
            "market_value": round(self.market_value(), 2),
            "equity": round(self.equity(), 2),
            "realized_pnl": round(self.realized_pnl, 2),
            "positions": [
                {
                    "symbol": p.symbol,
                    "qty": p.qty,
                    "available_qty": p.available_qty,
                    "avg_cost": round(p.avg_cost, 4),
                    "last_price": p.last_price,
                    "market_value": round(p.market_value, 2),
                    "unrealized_pnl": round(p.unrealized_pnl, 2),
                }
                for p in self.positions.values()
            ],
        }
