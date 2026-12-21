from datetime import datetime

from aqt.backtest import BacktestEngine
from aqt.data import SyntheticSource
from aqt.risk import RiskConfig, RiskManager
from aqt.strategy import create_strategy


def test_dual_ma_backtest_with_risk(tmp_path):
    src = SyntheticSource(seed=7)
    start, end = datetime(2023, 1, 1), datetime(2024, 12, 31)
    symbols = ["600519.SH", "000001.SZ", "300750.SZ"]
    data = {s: src.get_bars(s, start, end) for s in symbols}

    risk = RiskManager(
        RiskConfig(
            max_position_pct=0.30,
            max_total_position_pct=0.90,
            max_order_value=1e9,
            max_orders_per_minute=100,
            daily_loss_limit_pct=0.5,
        ),
        state_dir=str(tmp_path),
    )
    strategy = create_strategy("dual_ma", {"short": 5, "long": 20, "position_pct": 0.25})
    result = BacktestEngine(data, strategy, cash=1_000_000, risk=risk).run()
    m = result["metrics"]

    assert m["trading_days"] > 400
    assert m["final_equity"] > 0
    assert len(result["equity_curve"]) == m["trading_days"]
    assert m["trade_count"] > 0
    assert m["total_fee"] > 0
    # 总仓位受风控约束（允许少量价格波动导致的漂移）
    for point in result["equity_curve"]:
        assert point["position_pct"] <= 0.95
    # 每笔成交都应是整手
    for t in result["trades"]:
        assert t["qty"] % 100 == 0
        assert t["price"] > 0


def test_grid_strategy_runs(tmp_path):
    src = SyntheticSource(seed=3)
    bars = src.get_bars("000001.SZ", datetime(2024, 1, 1), datetime(2024, 6, 30))
    strategy = create_strategy("grid", {"grid_pct": 0.02, "order_value": 20000, "max_levels": 3})
    result = BacktestEngine({"000001.SZ": bars}, strategy, cash=200_000).run()
    m = result["metrics"]
    assert m["final_equity"] > 0
    assert m["trading_days"] == len(bars)
    assert m["total_return"] > -1


def test_same_seed_is_reproducible():
    src = SyntheticSource(seed=1)
    a = src.get_bars("600519.SH", datetime(2024, 1, 1), datetime(2024, 3, 1))
    b = src.get_bars("600519.SH", datetime(2024, 1, 1), datetime(2024, 3, 1))
    assert [x.close for x in a] == [x.close for x in b]
