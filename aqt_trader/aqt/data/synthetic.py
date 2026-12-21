"""离线合成行情：无需网络，用于回测演示与模拟盘联调。

价格由确定性随机数生成（按 symbol + 日期区间作种子），保证可复现。
"""
from __future__ import annotations

import random
import zlib
from datetime import datetime, time, timedelta
from typing import Optional

from .. import rules
from ..models import Bar
from .base import DataSource


class SyntheticSource(DataSource):
    def __init__(self, seed: int = 42, start_price: Optional[dict[str, float]] = None):
        self.seed = seed
        self.start_price = start_price or {}
        self._live: dict[str, tuple[float, float, float, random.Random]] = {}

    def _base_price(self, symbol: str) -> float:
        if symbol in self.start_price:
            return float(self.start_price[symbol])
        return 15.0 + (zlib.crc32(symbol.encode()) % 6000) / 100.0

    @staticmethod
    def _trading_days(start: datetime, end: datetime) -> list:
        days = []
        d = start.date()
        last = end.date()
        while d <= last:
            if d.weekday() < 5:
                days.append(d)
            d += timedelta(days=1)
        return days

    def get_bars(self, symbol: str, start: datetime, end: datetime, freq: str = "1d") -> list[Bar]:
        sym = rules.normalize_symbol(symbol)
        days = self._trading_days(start, end)
        if not days:
            return []
        rng = random.Random(f"{self.seed}:{sym}:{start.date()}:{end.date()}")
        prev = self._base_price(sym)
        bars: list[Bar] = []
        for d in days:
            up = rules.limit_up_price(prev, sym)
            down = rules.limit_down_price(prev, sym)
            o = prev * (1 + rng.gauss(0.0002, 0.006))
            path = [o]
            for _ in range(4):
                path.append(path[-1] * (1 + rng.gauss(0.0001, 0.009)))
            c = path[-1]
            hi = max(path) * (1 + abs(rng.gauss(0, 0.003)))
            lo = min(path) * (1 - abs(rng.gauss(0, 0.003)))
            o = min(max(o, down), up)
            c = min(max(c, down), up)
            hi = min(max(hi, max(o, c)), up)
            lo = max(min(lo, min(o, c)), down)
            volume = rng.randint(800_000, 15_000_000)
            dt = datetime.combine(d, time(15, 0))
            bars.append(Bar(
                symbol=sym, dt=dt,
                open=rules.round_price(o), high=rules.round_price(hi),
                low=rules.round_price(lo), close=rules.round_price(c),
                volume=float(volume), amount=round(volume * c, 2),
                prev_close=rules.round_price(prev),
            ))
            prev = c
        return bars

    def get_quote(self, symbol: str) -> Optional[Bar]:
        sym = rules.normalize_symbol(symbol)
        now = datetime.now()
        if sym not in self._live:
            bars = self.get_bars(sym, now - timedelta(days=90), now)
            if bars:
                price, prev_close = bars[-1].close, bars[-1].prev_close or bars[-1].close
            else:
                price = prev_close = self._base_price(sym)
            self._live[sym] = (price, prev_close, price, random.Random(f"live:{self.seed}:{sym}"))
        price, prev_close, open_px, rng = self._live[sym]
        up = rules.limit_up_price(prev_close, sym)
        down = rules.limit_down_price(prev_close, sym)
        price = min(max(price * (1 + rng.gauss(0, 0.0015)), down), up)
        self._live[sym] = (price, prev_close, open_px, rng)
        p = rules.round_price(price)
        return Bar(
            symbol=sym, dt=now, open=rules.round_price(open_px), high=p, low=p,
            close=p, volume=100_000.0, amount=100_000.0 * p, prev_close=prev_close,
        )
