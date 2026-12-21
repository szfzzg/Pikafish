"""A股交易规则：代码规范化、涨跌停、手数、费用、交易时段。

注意：节假日日历未内置，实盘依赖行情/柜台；回测按工作日近似。
"""
from __future__ import annotations

from datetime import datetime, time
from decimal import Decimal, ROUND_HALF_UP
from typing import Optional

from .models import Side

LOT_SIZE = 100


def round_price(x: float) -> float:
    return float(Decimal(repr(float(x))).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP))


def normalize_symbol(symbol: str) -> str:
    """把 600519 / sh600519 / 600519.sh 统一为 600519.SH。"""
    s = symbol.strip().upper()
    if len(s) > 2 and s[:2] in ("SH", "SZ", "BJ") and s[2:].isdigit():
        return f"{s[2:]}.{s[:2]}"
    if "." in s:
        code, market = s.split(".", 1)
        return f"{code}.{market}"
    code = s
    if code.startswith(("43", "83", "87", "88", "92")):
        return f"{code}.BJ"
    if code.startswith(("6", "9")):
        return f"{code}.SH"
    if code.startswith(("0", "2", "3")):
        return f"{code}.SZ"
    return f"{code}.SH"


def board(symbol: str) -> str:
    sym = normalize_symbol(symbol)
    code = sym.split(".")[0]
    if sym.endswith(".BJ"):
        return "BJ"
    if code.startswith(("300", "301")):
        return "CYB"  # 创业板
    if code.startswith(("688", "689")):
        return "KCB"  # 科创板
    return "MAIN"


def price_limit_pct(symbol: str, is_st: bool = False) -> float:
    b = board(symbol)
    if b == "BJ":
        return 0.30
    if b in ("CYB", "KCB"):
        return 0.20
    return 0.05 if is_st else 0.10


def limit_up_price(prev_close: float, symbol: str, is_st: bool = False) -> float:
    return round_price(prev_close * (1 + price_limit_pct(symbol, is_st)))


def limit_down_price(prev_close: float, symbol: str, is_st: bool = False) -> float:
    return round_price(prev_close * (1 - price_limit_pct(symbol, is_st)))


def validate_qty(side: Side, qty: int, available_qty: Optional[int] = None) -> tuple[bool, str]:
    if not isinstance(qty, int) or qty <= 0:
        return False, "委托数量必须为正整数"
    if side == Side.BUY:
        if qty % LOT_SIZE != 0:
            return False, f"买入数量必须为 {LOT_SIZE} 股整数倍"
        return True, ""
    # 卖出：整手；清仓时允许零股
    if qty % LOT_SIZE != 0 and not (available_qty is not None and qty == available_qty):
        return False, f"卖出数量必须为 {LOT_SIZE} 股整数倍（清仓零股除外）"
    return True, ""


def calc_fee(
    side: Side,
    amount: float,
    commission_rate: float = 0.00025,
    min_commission: float = 5.0,
    stamp_tax_rate: float = 0.0005,
    transfer_fee_rate: float = 0.00001,
) -> float:
    """佣金(双向,最低5元) + 印花税(卖出) + 过户费(双向)。"""
    if amount <= 0:
        return 0.0
    commission = max(amount * commission_rate, min_commission)
    stamp = amount * stamp_tax_rate if side == Side.SELL else 0.0
    transfer = amount * transfer_fee_rate
    return round(commission + stamp + transfer, 2)


def is_trading_day(dt: datetime) -> bool:
    return dt.weekday() < 5


def is_trading_time(dt: datetime) -> bool:
    if not is_trading_day(dt):
        return False
    t = dt.time()
    return (time(9, 30) <= t <= time(11, 30)) or (time(13, 0) <= t <= time(15, 0))
