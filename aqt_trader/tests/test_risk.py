from datetime import datetime, timedelta

from aqt.models import Account, Order, Position, Side
from aqt.risk import RiskConfig, RiskManager

DT = datetime(2024, 1, 2, 10, 0)


def _order(side=Side.BUY, qty=100, price=100.0, symbol="600519.SH"):
    return Order(symbol=symbol, side=side, qty=qty, price=price)


def test_position_limit(tmp_path):
    rm = RiskManager(
        RiskConfig(
            max_position_pct=0.30, max_total_position_pct=1.0, max_order_value=1e9,
            max_orders_per_minute=100, min_cash_reserve=0, daily_loss_limit_pct=0,
        ),
        state_dir=str(tmp_path),
    )
    acc = Account(cash=100_000)
    ok, msg = rm.check(_order(qty=1000, price=100), acc, 100, DT)  # 10 万 > 3 万上限
    assert not ok and "单票" in msg
    ok2, _ = rm.check(_order(qty=100, price=100), acc, 100, DT)
    assert ok2


def test_rate_limit(tmp_path):
    rm = RiskManager(
        RiskConfig(
            max_position_pct=1.0, max_total_position_pct=1.0, max_order_value=1e9,
            max_orders_per_minute=2, min_cash_reserve=0, daily_loss_limit_pct=0,
        ),
        state_dir=str(tmp_path),
    )
    acc = Account(cash=10_000_000)
    assert rm.check(_order(), acc, 100, DT)[0]
    assert rm.check(_order(), acc, 100, DT)[0]
    ok, msg = rm.check(_order(), acc, 100, DT)
    assert not ok and "频率" in msg
    assert rm.check(_order(), acc, 100, DT + timedelta(minutes=2))[0]


def test_daily_loss_halt_and_kill_switch(tmp_path):
    rm = RiskManager(
        RiskConfig(
            max_position_pct=1.0, max_total_position_pct=1.0, max_order_value=1e9,
            max_orders_per_minute=100, min_cash_reserve=0, daily_loss_limit_pct=0.05,
        ),
        state_dir=str(tmp_path),
    )
    acc = Account(cash=100_000)
    assert rm.check(_order(), acc, 100, DT)[0]

    acc.cash = 94_000  # 当日亏损 6%，超过 5% 上限
    ok, msg = rm.check(_order(), acc, 100, DT)
    assert not ok and "当日亏损" in msg

    # 卖出（减仓）仍然允许
    acc.positions["600519.SH"] = Position("600519.SH", qty=100, available_qty=100, avg_cost=100, last_price=94)
    ok_sell, _ = rm.check(_order(side=Side.SELL, price=94), acc, 94, DT)
    assert ok_sell

    # 紧急停止开关：任何委托都被拒绝
    (tmp_path / "STOP_TRADING").write_text("stop", encoding="utf-8")
    ok_kill, msg_kill = rm.check(_order(side=Side.SELL, price=94), acc, 94, DT)
    assert not ok_kill and "紧急停止" in msg_kill


def test_blacklist(tmp_path):
    rm = RiskManager(RiskConfig(blacklist=["600519"]), state_dir=str(tmp_path))
    acc = Account(cash=100_000)
    ok, msg = rm.check(_order(), acc, 100, DT)
    assert not ok and "黑名单" in msg
