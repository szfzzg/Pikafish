"""实盘/模拟盘运行引擎：定时拉取行情 -> 策略信号 -> 风控 -> 券商下单 -> 状态持久化。"""
from __future__ import annotations

import json
import logging
import time
from collections import deque
from datetime import datetime, timedelta
from pathlib import Path
from typing import Optional

from . import rules
from .broker.base import Broker
from .context import StrategyContext
from .data.base import DataSource
from .risk import RiskManager
from .strategy.base import Strategy

log = logging.getLogger("aqt.live")


class LiveEngine:
    def __init__(
        self,
        broker: Broker,
        data_source: DataSource,
        symbols: list[str],
        strategy: Strategy,
        interval: float = 5.0,
        duration: Optional[float] = None,
        risk: Optional[RiskManager] = None,
        state_dir: str = "state",
        allow_outside_hours: bool = False,
        warmup_days: int = 90,
        max_history: int = 500,
    ):
        self.broker = broker
        self.data = data_source
        self.symbols = [rules.normalize_symbol(s) for s in symbols]
        self.strategy = strategy
        self.interval = float(interval)
        self.duration = float(duration) if duration else None
        self.risk = risk
        self.state_dir = Path(state_dir)
        self.state_dir.mkdir(parents=True, exist_ok=True)
        self.allow_outside_hours = allow_outside_hours
        self.warmup_days = warmup_days
        self.history: dict[str, deque] = {s: deque(maxlen=max_history) for s in self.symbols}
        self.ctx = StrategyContext(
            broker, self.symbols, self.history, risk=risk,
            logger=logging.getLogger("aqt.strategy"),
        )
        self._stop = False

    def stop(self) -> None:
        self._stop = True

    # ------------------------------------------------------------------ 预热
    def _warmup(self) -> None:
        end = datetime.now()
        start = end - timedelta(days=self.warmup_days)
        for sym in self.symbols:
            try:
                bars = self.data.get_bars(sym, start, end)
            except Exception as e:
                log.warning("预热 %s 历史行情失败: %s", sym, e)
                continue
            for b in bars[-(self.history[sym].maxlen or 500):]:
                b.symbol = sym
                self.history[sym].append(b)
            if bars:
                pos = self.broker.get_account().positions.get(sym)
                if pos and not pos.last_price:
                    pos.last_price = bars[-1].close
            log.info("预热 %s: %d 根历史K线", sym, len(self.history[sym]))

    # ------------------------------------------------------------------ 主循环
    def run(self) -> None:
        self.broker.connect()
        try:
            self._warmup()
            self.ctx.now = datetime.now()
            self.strategy.on_start(self.ctx)
            started = time.monotonic()
            log.info(
                "引擎启动: broker=%s 策略=%s 标的=%s 轮询间隔=%.1fs",
                self.broker.name, self.strategy.name, ",".join(self.symbols), self.interval,
            )
            while not self._stop:
                if self.duration and time.monotonic() - started >= self.duration:
                    break
                if self.risk is not None and self.risk.kill_switch_active():
                    log.warning("检测到紧急停止开关 %s，停止交易", self.risk.cfg.kill_switch_file)
                    break
                now = datetime.now()
                if not self.allow_outside_hours and not rules.is_trading_time(now):
                    self._persist(now)
                    self._sleep(min(self.interval, 5.0))
                    continue
                self._tick(now)
                self._sleep(self.interval)
        finally:
            try:
                self.strategy.on_stop(self.ctx)
            except Exception:
                log.exception("策略 on_stop 异常")
            self._persist(datetime.now())
            try:
                self.broker.disconnect()
            except Exception:
                log.exception("断开连接异常")
            log.info("引擎已停止")

    def _tick(self, now: datetime) -> None:
        self.ctx.now = now
        for sym in self.symbols:
            if self._stop:
                return
            try:
                bar = self.data.get_quote(sym)
            except Exception as e:
                log.error("获取 %s 行情失败: %s", sym, e)
                continue
            if bar is None:
                continue
            bar.symbol = sym
            if self.broker.name == "paper":
                self.broker.on_bar(bar)
            self.history[sym].append(bar)
            try:
                self.strategy.on_bar(self.ctx, bar)
            except Exception:
                log.exception("策略 on_bar 异常 (%s)", sym)
        try:
            self.broker.poll()
        except Exception:
            log.exception("broker.poll 异常")
        self._persist(now)

    def _sleep(self, seconds: float) -> None:
        deadline = time.monotonic() + max(0.0, seconds)
        while not self._stop and time.monotonic() < deadline:
            time.sleep(min(0.2, max(0.0, deadline - time.monotonic())))

    def _persist(self, now: datetime) -> None:
        try:
            orders = []
            for o in self.broker.get_orders()[-200:]:
                orders.append({
                    "order_id": o.order_id,
                    "symbol": o.symbol,
                    "side": o.side.value,
                    "qty": o.qty,
                    "price": o.price,
                    "status": o.status.value,
                    "filled_qty": o.filled_qty,
                    "avg_fill_price": o.avg_fill_price,
                    "fee": o.fee,
                    "reason": o.reason,
                    "broker_order_id": o.broker_order_id,
                })
            state = {
                "updated_at": now.isoformat(),
                "broker": self.broker.name,
                "strategy": self.strategy.name,
                "symbols": self.symbols,
                "account": self.broker.get_account().to_dict(),
                "orders": orders,
            }
            tmp = self.state_dir / "state.json.tmp"
            tmp.write_text(json.dumps(state, ensure_ascii=False, indent=2), encoding="utf-8")
            tmp.replace(self.state_dir / "state.json")
        except Exception:
            log.exception("持久化状态失败")
