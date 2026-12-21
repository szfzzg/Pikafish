"""本地 CSV 行情源。

文件命名：<data_dir>/<symbol>.csv，例如 600519.SH.csv。
列名支持 date/open/high/low/close/volume/amount/prev_close（或中文：日期/开盘/最高/最低/收盘/成交量/成交额/昨收）。
"""
from __future__ import annotations

from datetime import datetime, timedelta
from pathlib import Path
from typing import Optional

import pandas as pd

from .. import rules
from ..models import Bar
from .base import DataSource


class CsvSource(DataSource):
    def __init__(self, data_dir: str):
        self.data_dir = Path(data_dir)
        self._cache: dict[str, pd.DataFrame] = {}

    def _load(self, symbol: str) -> pd.DataFrame:
        if symbol in self._cache:
            return self._cache[symbol]
        code = symbol.split(".")[0]
        candidates = [
            self.data_dir / f"{symbol}.csv",
            self.data_dir / f"{symbol.replace('.', '_')}.csv",
            self.data_dir / f"{code}.csv",
        ]
        path = next((p for p in candidates if p.exists()), None)
        if path is None:
            raise FileNotFoundError(f"找不到 {symbol} 的 CSV 数据，已尝试: {[str(p) for p in candidates]}")
        df = pd.read_csv(path)
        lower = {str(c).strip().lower(): c for c in df.columns}

        def pick(*names):
            for n in names:
                if n in lower:
                    return lower[n]
            return None

        date_col = pick("date", "datetime", "time", "trade_date", "日期", "时间")
        mapping = {
            "open": pick("open", "开盘"),
            "high": pick("high", "最高"),
            "low": pick("low", "最低"),
            "close": pick("close", "收盘"),
            "volume": pick("volume", "vol", "成交量"),
            "amount": pick("amount", "成交额"),
            "prev_close": pick("prev_close", "昨收", "pre_close"),
        }
        if date_col is None or any(mapping[k] is None for k in ("open", "high", "low", "close")):
            raise ValueError(f"{path} 缺少必要列（date/open/high/low/close）")
        out = pd.DataFrame({"dt": pd.to_datetime(df[date_col])})
        for k, c in mapping.items():
            if c is not None:
                out[k] = pd.to_numeric(df[c], errors="coerce")
        out = out.sort_values("dt").reset_index(drop=True)
        self._cache[symbol] = out
        return out

    def get_bars(self, symbol: str, start: datetime, end: datetime, freq: str = "1d") -> list[Bar]:
        sym = rules.normalize_symbol(symbol)
        df = self._load(sym)
        s = pd.Timestamp(start)
        e = pd.Timestamp(end)
        sub = df[(df["dt"] >= s) & (df["dt"] <= e)]
        bars: list[Bar] = []
        prev_close: Optional[float] = None
        for rec in sub.to_dict("records"):
            dt = rec["dt"].to_pydatetime()
            if freq == "1d" and dt.hour == 0 and dt.minute == 0:
                dt = dt.replace(hour=15)
            pc = rec.get("prev_close")
            bar = Bar(
                symbol=sym, dt=dt,
                open=float(rec["open"]), high=float(rec["high"]),
                low=float(rec["low"]), close=float(rec["close"]),
                volume=float(rec.get("volume") or 0.0),
                amount=float(rec.get("amount") or 0.0),
                prev_close=float(pc) if pc is not None and pc == pc else prev_close,
            )
            bars.append(bar)
            prev_close = bar.close
        return bars

    def get_quote(self, symbol: str) -> Optional[Bar]:
        sym = rules.normalize_symbol(symbol)
        df = self._load(sym)
        if df.empty:
            return None
        rec = df.iloc[-1]
        dt = rec["dt"].to_pydatetime() + timedelta(days=1)
        pc = rec.get("prev_close")
        return Bar(
            symbol=sym, dt=datetime.now(),
            open=float(rec["open"]), high=float(rec["high"]),
            low=float(rec["low"]), close=float(rec["close"]),
            volume=float(rec.get("volume") or 0.0), amount=float(rec.get("amount") or 0.0),
            prev_close=float(pc) if pc is not None and pc == pc else float(rec["close"]),
        )
