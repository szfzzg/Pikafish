from aqt.broker.paper import PaperBroker
from aqt.data import SyntheticSource
from aqt.live import LiveEngine
from aqt.strategy import Strategy


class BuyOnce(Strategy):
    name = "buy_once"

    def on_start(self, ctx):
        self.done = False

    def on_bar(self, ctx, bar):
        if not self.done:
            self.done = True
            ctx.buy(bar.symbol, 100, reason="测试买入")


def test_live_paper_places_order_and_persists_state(tmp_path):
    broker = PaperBroker(cash=100_000, fill_on_submit=True)
    engine = LiveEngine(
        broker, SyntheticSource(seed=1), ["600519.SH"], BuyOnce(),
        interval=0.05, duration=0.3, state_dir=str(tmp_path),
        allow_outside_hours=True, warmup_days=30,
    )
    engine.run()
    acc = broker.get_account()
    assert acc.positions["600519.SH"].qty == 100
    assert (tmp_path / "state.json").exists()
    assert "600519.SH" in (tmp_path / "state.json").read_text(encoding="utf-8")


def test_live_engine_stops_on_kill_switch(tmp_path):
    (tmp_path / "STOP_TRADING").write_text("stop", encoding="utf-8")
    from aqt.risk import RiskConfig, RiskManager

    risk = RiskManager(RiskConfig(), state_dir=str(tmp_path))
    broker = PaperBroker(cash=100_000, fill_on_submit=True)
    engine = LiveEngine(
        broker, SyntheticSource(seed=1), ["600519.SH"], BuyOnce(),
        interval=0.05, duration=5.0, risk=risk, state_dir=str(tmp_path),
        allow_outside_hours=True, warmup_days=30,
    )
    engine.run()  # 应立即因 STOP_TRADING 退出，而不是跑满 5 秒
    assert broker.get_account().positions == {}
