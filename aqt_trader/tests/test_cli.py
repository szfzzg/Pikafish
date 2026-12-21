from aqt.cli import main


def test_backtest_cli_synthetic(tmp_path):
    out = tmp_path / "bt"
    rc = main([
        "backtest",
        "--strategy", "dual_ma",
        "--symbols", "600519.SH,000001.SZ",
        "--start", "2024-01-01",
        "--end", "2024-06-30",
        "--source", "synthetic",
        "--cash", "500000",
        "--output", str(out),
    ])
    assert rc == 0
    assert (out / "result.json").exists()
    assert (out / "equity.csv").exists()
    assert (out / "trades.csv").exists()


def test_live_requires_explicit_confirmation(monkeypatch):
    monkeypatch.delenv("AQT_LIVE_TRADING", raising=False)
    rc = main(["live", "--strategy", "dual_ma"])
    assert rc == 2


def test_web_live_requires_explicit_confirmation(monkeypatch):
    monkeypatch.delenv("AQT_LIVE_TRADING", raising=False)
    rc = main(["web", "--mode", "live"])
    assert rc == 2


def test_list_strategies(capsys):
    rc = main(["list-strategies"])
    assert rc == 0
    out = capsys.readouterr().out
    assert "dual_ma" in out and "grid" in out
