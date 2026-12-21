import json
import threading
import urllib.error
import urllib.request

import pytest

from aqt.config import DEFAULT_CONFIG
from aqt.web import TradingService, make_server

TOKEN = "secret"


@pytest.fixture
def web(tmp_path):
    svc = TradingService(
        dict(DEFAULT_CONFIG), mode="paper", token=TOKEN,
        state_dir=str(tmp_path / "state"), cash=200_000,
    )
    server = make_server(svc, "127.0.0.1", 0)
    port = server.server_address[1]
    t = threading.Thread(target=server.serve_forever, kwargs={"poll_interval": 0.05}, daemon=True)
    t.start()
    yield svc, f"http://127.0.0.1:{port}"
    svc.shutdown()
    server.shutdown()
    server.server_close()
    t.join(timeout=2)


def _req(url, method="GET", body=None, token=None):
    data = json.dumps(body).encode("utf-8") if body is not None else None
    req = urllib.request.Request(url, data=data, method=method)
    req.add_header("Content-Type", "application/json")
    if token:
        req.add_header("X-Auth-Token", token)
    try:
        with urllib.request.urlopen(req, timeout=5) as resp:
            return resp.status, json.loads(resp.read().decode("utf-8"))
    except urllib.error.HTTPError as e:
        return e.code, json.loads(e.read().decode("utf-8"))


def test_static_and_auth(web):
    svc, base = web
    with urllib.request.urlopen(base + "/", timeout=5) as r:
        assert r.status == 200
        html = r.read().decode("utf-8")
        assert "AQT" in html
    with urllib.request.urlopen(base + "/app.js", timeout=5) as r:
        assert r.status == 200

    code, _ = _req(base + "/api/status")
    assert code == 401
    code, _ = _req(base + "/api/login", "POST", {"token": "wrong"})
    assert code == 401
    code, data = _req(base + "/api/login", "POST", {"token": TOKEN})
    assert code == 200 and data["ok"] is True

    code, data = _req(base + "/api/status", token=TOKEN)
    assert code == 200
    assert data["mode"] == "paper"
    assert data["running"] is False
    assert data["account"]["equity"] == 200_000.0


def test_manual_order_and_kill_switch(web):
    svc, base = web
    # 缺少 confirm 被拒绝
    code, _ = _req(
        base + "/api/order", "POST",
        {"symbol": "600519.SH", "side": "BUY", "qty": 100}, token=TOKEN,
    )
    assert code == 400

    code, data = _req(
        base + "/api/order", "POST",
        {"symbol": "600519.SH", "side": "BUY", "qty": 100, "confirm": True}, token=TOKEN,
    )
    assert code == 200, data
    assert data["order"]["status"] == "FILLED"

    code, status = _req(base + "/api/status", token=TOKEN)
    assert status["account"]["positions"][0]["qty"] == 100
    code, trades = _req(base + "/api/trades", token=TOKEN)
    assert len(trades["trades"]) == 1

    # 整手校验
    code, data = _req(
        base + "/api/order", "POST",
        {"symbol": "000001.SZ", "side": "BUY", "qty": 150, "confirm": True}, token=TOKEN,
    )
    assert code == 200 and data["order"]["status"] == "REJECTED"

    # 紧急停止后拒绝新委托
    code, data = _req(base + "/api/kill-switch", "POST", {"active": True}, token=TOKEN)
    assert code == 200 and data["kill_switch"] is True
    code, data = _req(
        base + "/api/order", "POST",
        {"symbol": "000001.SZ", "side": "BUY", "qty": 100, "confirm": True}, token=TOKEN,
    )
    assert code == 409 and "风控" in data["error"]

    code, data = _req(base + "/api/kill-switch", "POST", {"active": False}, token=TOKEN)
    assert code == 200 and data["kill_switch"] is False


def test_start_stop_engine_and_logs(web):
    svc, base = web
    code, data = _req(
        base + "/api/strategy/start", "POST",
        {"strategy": "dual_ma", "symbols": ["600519.SH"], "params": {"short": 2, "long": 4}, "interval": 0.1},
        token=TOKEN,
    )
    assert code == 200, data
    assert data["engine"]["strategy"] == "dual_ma"
    assert data["engine"]["symbols"] == ["600519.SH"]

    # 重复启动冲突
    code, data = _req(
        base + "/api/strategy/start", "POST",
        {"strategy": "dual_ma", "symbols": ["600519.SH"]}, token=TOKEN,
    )
    assert code == 409

    code, status = _req(base + "/api/status", token=TOKEN)
    assert status["running"] is True

    code, logs = _req(base + "/api/logs?lines=50", token=TOKEN)
    assert code == 200 and len(logs["lines"]) > 0

    code, data = _req(base + "/api/strategy/stop", "POST", {}, token=TOKEN)
    assert code == 200 and data["stopped"] is True
    code, status = _req(base + "/api/status", token=TOKEN)
    assert status["running"] is False

    # 未知策略报错
    code, data = _req(
        base + "/api/strategy/start", "POST",
        {"strategy": "no_such", "symbols": ["600519.SH"]}, token=TOKEN,
    )
    assert code == 400 and "未知策略" in data["error"]
