"""手机控制台后端服务：管理券商连接、策略引擎线程、手动下单、紧急停止与日志。"""
from __future__ import annotations

import logging
import secrets
import threading
import time
from collections import deque
from datetime import datetime
from pathlib import Path
from typing import Optional

from .. import __version__, rules
from ..broker.base import Broker
from ..broker.paper import PaperBroker
from ..broker.qmt import QmtBroker
from ..config import load_config
from ..data import create_data_source
from ..data.base import DataSource
from ..live import LiveEngine
from ..models import Order, OrderStatus, OrderType, Side
from ..risk import RiskConfig, RiskManager
from ..strategy import STRATEGIES, create_strategy

log = logging.getLogger("aqt.web")


class RingBufferHandler(logging.Handler):
    """把日志同时保留在内存环形缓冲区，供手机端查看。"""

    def __init__(self, maxlen: int = 500):
        super().__init__()
        self.records: deque[str] = deque(maxlen=maxlen)
        self._lock = threading.Lock()

    def emit(self, record: logging.LogRecord) -> None:
        try:
            msg = self.format(record)
        except Exception:
            msg = record.getMessage()
        with self._lock:
            self.records.append(msg)

    def lines(self, n: int = 200) -> list[str]:
        with self._lock:
            return list(self.records)[-n:]


class TradingService:
    def __init__(
        self,
        cfg: dict,
        mode: str = "paper",
        token: str = "",
        state_dir: str = "state",
        cash: Optional[float] = None,
        source: Optional[str] = None,
        interval: Optional[float] = None,
        allow_outside_hours: Optional[bool] = None,
    ):
        if mode not in ("paper", "live"):
            raise ValueError("mode 只能是 paper 或 live")
        self.cfg = cfg
        self.mode = mode
        self.token = token or secrets.token_urlsafe(12)
        self.state_dir = Path(state_dir)
        self.state_dir.mkdir(parents=True, exist_ok=True)
        self.static_dir = Path(__file__).parent / "static"

        self.lock = threading.RLock()
        self.log_handler = RingBufferHandler()
        self.log_handler.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(message)s", "%H:%M:%S"))
        self.log_handler.setLevel(logging.INFO)
        self._aqt_logger = logging.getLogger("aqt")
        if self._aqt_logger.getEffectiveLevel() > logging.INFO:
            self._aqt_logger.setLevel(logging.INFO)
        self._aqt_logger.addHandler(self.log_handler)

        self.risk = RiskManager(RiskConfig.from_dict(cfg.get("risk", {})), state_dir=str(self.state_dir))
        self._build_broker_and_data(cash, source, interval, allow_outside_hours)

        self.engine: Optional[LiveEngine] = None
        self.engine_thread: Optional[threading.Thread] = None
        self.engine_info: dict = {}
        self.started_at: Optional[str] = None
        self.connection_error: str = ""
        self.equity_curve: deque[dict] = deque(maxlen=2880)
        self._last_sample_ts = 0.0

        if self.mode == "live":
            self._ensure_connected()

    # ------------------------------------------------------------------ 初始化
    def _build_broker_and_data(
        self, cash: Optional[float], source: Optional[str], interval: Optional[float], allow_outside: Optional[bool]
    ) -> None:
        cfg = self.cfg
        source_name = (source or cfg["data"]["source"]).lower()
        if self.mode == "live" and source_name == "synthetic" and not source:
            source_name = "akshare"
        self.source_name = source_name
        self.data: DataSource = create_data_source(source_name, cfg["data"]["data_dir"])

        if self.mode == "paper":
            cash_val = cash if cash is not None else float(cfg["backtest"]["cash"])
            self.broker: Broker = PaperBroker(
                cash=cash_val, fill_on_submit=True, slippage_bps=float(cfg["backtest"]["slippage_bps"])
            )
        else:
            q = cfg.get("qmt", {})
            self.broker = QmtBroker(
                userdata_path=q.get("userdata_path", ""),
                account_id=q.get("account_id", ""),
                session_id=q.get("session_id"),
                strategy_name=q.get("strategy_name", "aqt"),
            )

        self.interval = interval if interval is not None else float(cfg["live"]["interval"])
        if allow_outside is None:
            allow_outside = bool(cfg["live"].get("allow_outside_hours"))
        if self.mode == "paper" and source_name == "synthetic":
            allow_outside = True
        self.allow_outside_hours = bool(allow_outside)

    def _ensure_connected(self) -> bool:
        """实盘模式确保 QMT 已连接；失败时记录错误但不抛出。"""
        if self.mode != "live":
            return True
        if getattr(self.broker, "connected", False):
            return True
        try:
            self.broker.connect()
            self.connection_error = ""
            return True
        except Exception as e:
            self.connection_error = str(e)
            log.error("QMT 连接失败: %s", e)
            return False

    # ------------------------------------------------------------------ 状态
    def _sample_equity(self, force: bool = False) -> None:
        now = time.time()
        if not force and now - self._last_sample_ts < 5.0:
            return
        self._last_sample_ts = now
        try:
            acc = self.broker.get_account()
            self.equity_curve.append({
                "t": datetime.now().isoformat(timespec="seconds"),
                "equity": round(acc.equity(), 2),
                "cash": round(acc.cash, 2),
                "market_value": round(acc.market_value(), 2),
            })
        except Exception:
            log.exception("采样权益失败")

    def get_status(self) -> dict:
        with self.lock:
            if self.mode == "live" and not getattr(self.broker, "connected", False):
                self._ensure_connected()
            running = self.engine is not None and self.engine_thread is not None and self.engine_thread.is_alive()
            if running:
                self._sample_equity()
            acc = self.broker.get_account()
            return {
                "version": __version__,
                "mode": self.mode,
                "broker": self.broker.name,
                "source": self.source_name,
                "running": running,
                "engine": self.engine_info if running else None,
                "started_at": self.started_at if running else None,
                "account": acc.to_dict(),
                "equity_curve": list(self.equity_curve),
                "risk": {
                    "kill_switch": self.risk.kill_switch_active(),
                    "daily_pnl_pct": round(self.risk.daily_pnl_pct(acc.equity()), 6),
                    "cfg": self.cfg.get("risk", {}),
                },
                "connection_error": self.connection_error,
                "server_time": datetime.now().isoformat(timespec="seconds"),
            }

    def get_orders(self, limit: int = 100) -> list[dict]:
        with self.lock:
            orders = self.broker.get_orders()[-limit:]
            out = []
            for o in reversed(orders):
                out.append({
                    "order_id": o.order_id,
                    "symbol": o.symbol,
                    "side": o.side.value,
                    "qty": o.qty,
                    "price": o.price,
                    "order_type": o.order_type.value,
                    "status": o.status.value,
                    "filled_qty": o.filled_qty,
                    "avg_fill_price": o.avg_fill_price,
                    "fee": o.fee,
                    "reason": o.reason,
                    "broker_order_id": o.broker_order_id,
                    "created_at": str(o.created_at) if o.created_at else None,
                    "updated_at": str(o.updated_at) if o.updated_at else None,
                })
            return out

    def get_trades(self, limit: int = 100) -> list[dict]:
        with self.lock:
            paper_trades = getattr(self.broker, "trades", None)
            if not paper_trades:
                return []
            return list(reversed(paper_trades[-limit:]))

    def get_logs(self, lines: int = 200) -> list[str]:
        return self.log_handler.lines(lines)

    def get_config_public(self) -> dict:
        return {
            "mode": self.mode,
            "strategies": {
                name: cls.default_params for name, cls in STRATEGIES.items()
            },
            "default_strategy": self.cfg.get("strategy", {}).get("name", "dual_ma"),
            "default_symbols": self.cfg.get("strategy", {}).get("symbols", []),
            "risk": self.cfg.get("risk", {}),
            "interval": self.interval,
            "allow_outside_hours": self.allow_outside_hours,
            "source": self.source_name,
        }

    # ------------------------------------------------------------------ 策略引擎
    def start_engine(
        self,
        strategy_name: str,
        params: Optional[dict] = None,
        symbols: Optional[list[str]] = None,
        interval: Optional[float] = None,
    ) -> dict:
        with self.lock:
            if self.engine_thread is not None and self.engine_thread.is_alive():
                raise RuntimeError("策略引擎已在运行，请先停止")
            if self.mode == "live" and not self._ensure_connected():
                raise RuntimeError(f"QMT 未连接: {self.connection_error}")
            strategy_name = (strategy_name or self.cfg["strategy"]["name"]).lower()
            strategy = create_strategy(strategy_name, params or {})
            raw_symbols = symbols or self.cfg["strategy"]["symbols"]
            syms = [rules.normalize_symbol(s) for s in raw_symbols if str(s).strip()]
            if not syms:
                raise RuntimeError("至少需要一个标的")

            self.risk = RiskManager(RiskConfig.from_dict(self.cfg.get("risk", {})), state_dir=str(self.state_dir))
            engine = LiveEngine(
                self.broker, self.data, syms, strategy,
                interval=interval or self.interval, risk=self.risk,
                state_dir=str(self.state_dir), allow_outside_hours=self.allow_outside_hours,
            )
            self.engine = engine
            self.engine_info = {
                "strategy": strategy.name,
                "params": strategy.params,
                "symbols": syms,
                "interval": engine.interval,
                "allow_outside_hours": self.allow_outside_hours,
            }
            self.started_at = datetime.now().isoformat(timespec="seconds")
            self._sample_equity(force=True)
            t = threading.Thread(target=self._run_engine, args=(engine,), name="aqt-engine", daemon=True)
            self.engine_thread = t
            t.start()
            log.info("手机端启动策略: %s 标的=%s 参数=%s", strategy.name, syms, strategy.params)
            return self.engine_info

    def _run_engine(self, engine: LiveEngine) -> None:
        try:
            engine.run()
        except Exception:
            log.exception("策略引擎异常退出")
        finally:
            with self.lock:
                if self.engine is engine:
                    self.engine_info = {}
                    self.started_at = None
            self._sample_equity(force=True)

    def stop_engine(self, timeout: float = 8.0) -> bool:
        with self.lock:
            engine = self.engine
            thread = self.engine_thread
        if engine is None or thread is None or not thread.is_alive():
            return False
        log.info("手机端请求停止策略引擎")
        engine.stop()
        thread.join(timeout=timeout)
        with self.lock:
            if self.engine is engine and not thread.is_alive():
                self.engine = None
                self.engine_thread = None
                self.engine_info = {}
                self.started_at = None
        return not thread.is_alive()

    # ------------------------------------------------------------------ 手动下单
    def place_order(
        self, symbol: str, side: str, qty: int, price: Optional[float] = None, reason: str = "手机手动下单"
    ) -> dict:
        with self.lock:
            sym = rules.normalize_symbol(symbol)
            side_enum = Side(side.upper())
            qty = int(qty)
            price_val = float(price) if price not in (None, "") else None

            if self.mode == "live" and not self._ensure_connected():
                raise RuntimeError(f"QMT 未连接: {self.connection_error}")

            # 模拟盘手动下单需要最新行情来撮合
            if isinstance(self.broker, PaperBroker):
                bar = self.data.get_quote(sym)
                if bar is None:
                    raise RuntimeError(f"无法获取 {sym} 实时行情（停牌或数据源异常）")
                bar.symbol = sym
                self.broker.on_bar(bar)
                ref_price = price_val or bar.close
            else:
                ref_price = price_val or self._last_price_from_positions(sym)
                if not ref_price:
                    bar = self.data.get_quote(sym)
                    ref_price = bar.close if bar else 0.0
                if not ref_price:
                    raise RuntimeError(f"无法确定 {sym} 参考价，请填写限价")

            order = Order(
                symbol=sym, side=side_enum, qty=qty, price=price_val,
                order_type=OrderType.LIMIT if price_val is not None else OrderType.MARKET,
                created_at=datetime.now(), reason=reason,
            )
            ok, msg = self.risk.check(order, self.broker.get_account(), ref_price, datetime.now())
            if not ok:
                log.warning("[风控] 手机手动委托被拒绝: %s", msg)
                raise RuntimeError(f"风控拒绝: {msg}")

            result = self.broker.submit_order(order)
            log.info(
                "[手动委托] %s %s %d @ %s -> %s %s",
                side_enum.value, sym, qty, price_val if price_val is not None else "市价",
                result.status.value, result.reason,
            )
            if isinstance(self.broker, PaperBroker) and result.status == OrderStatus.FILLED:
                self._sample_equity(force=True)
            return self.get_orders(limit=1)[0]

    def _last_price_from_positions(self, sym: str) -> float:
        pos = self.broker.get_account().positions.get(sym)
        return pos.last_price if pos else 0.0

    def cancel_order(self, order_id: str) -> bool:
        with self.lock:
            ok = self.broker.cancel_order(order_id)
            if ok:
                log.info("撤单成功: %s", order_id)
            return ok

    # ------------------------------------------------------------------ 紧急停止
    def set_kill_switch(self, active: bool) -> bool:
        path = self.state_dir / self.risk.cfg.kill_switch_file
        with self.lock:
            if active:
                path.write_text(f"activated at {datetime.now().isoformat()}\n", encoding="utf-8")
                log.warning("紧急停止开关已开启（%s）", path)
            else:
                if path.exists():
                    path.unlink()
                log.warning("紧急停止开关已解除")
            return self.risk.kill_switch_active()

    def shutdown(self) -> None:
        try:
            self.stop_engine()
        except Exception:
            pass
        try:
            if self.mode == "live":
                self.broker.disconnect()
        except Exception:
            pass
        try:
            self._aqt_logger.removeHandler(self.log_handler)
        except Exception:
            pass
