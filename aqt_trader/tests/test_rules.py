from datetime import datetime

from aqt import rules
from aqt.models import Side


def test_normalize_symbol():
    assert rules.normalize_symbol("600519") == "600519.SH"
    assert rules.normalize_symbol("sh600519") == "600519.SH"
    assert rules.normalize_symbol("000001.sz") == "000001.SZ"
    assert rules.normalize_symbol("300750") == "300750.SZ"
    assert rules.normalize_symbol("688981") == "688981.SH"
    assert rules.normalize_symbol("830799") == "830799.BJ"
    assert rules.normalize_symbol("920001") == "920001.BJ"


def test_price_limits():
    assert rules.price_limit_pct("600519.SH") == 0.10
    assert rules.price_limit_pct("300750.SZ") == 0.20
    assert rules.price_limit_pct("688981.SH") == 0.20
    assert rules.price_limit_pct("830799.BJ") == 0.30
    assert rules.price_limit_pct("600519.SH", is_st=True) == 0.05
    assert rules.limit_up_price(10.0, "600519.SH") == 11.0
    assert rules.limit_down_price(10.0, "600519.SH") == 9.0
    # 四舍五入到分
    assert rules.limit_up_price(10.05, "600519.SH") == 11.06


def test_qty_rules():
    assert rules.validate_qty(Side.BUY, 100)[0]
    assert not rules.validate_qty(Side.BUY, 150)[0]
    assert not rules.validate_qty(Side.SELL, 50)[0]
    assert rules.validate_qty(Side.SELL, 50, available_qty=50)[0]
    assert not rules.validate_qty(Side.BUY, 0)[0]
    assert not rules.validate_qty(Side.BUY, -100)[0]


def test_fee():
    # 买入 1 万：佣金最低 5 元 + 过户费 0.1 元
    assert rules.calc_fee(Side.BUY, 10_000) == 5.1
    # 卖出 10 万：佣金 25 + 印花税 50 + 过户费 1
    assert rules.calc_fee(Side.SELL, 100_000) == 76.0


def test_trading_time():
    assert rules.is_trading_time(datetime(2024, 1, 2, 10, 0))  # 周二上午
    assert not rules.is_trading_time(datetime(2024, 1, 2, 12, 0))  # 午休
    assert rules.is_trading_time(datetime(2024, 1, 2, 14, 59))
    assert not rules.is_trading_time(datetime(2024, 1, 6, 10, 0))  # 周六
