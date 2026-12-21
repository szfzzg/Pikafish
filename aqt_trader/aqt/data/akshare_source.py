"""AKShare 行情源（免费，无需 token）。需要 pip install akshare 且可访问网络。"""
from __future__ import annotations

import time
from datetime import datetime
from typing import Optional

from .. import rules
from ..models import Bar
from .base import DataSource


class AkshareSource(DataSource):
    def __init__(self, spot_ttl: float = 5.0):
        try:
            import akshare as ak
        except ImportError as e:
            raise RuntimeError("未安装 akshare，请先执行: pip install akshare") from e
        self.ak = ak
        self.spot_ttl = spot_ttl
        self._spot_ts = 0.0
        self._spot_df = None

    def get_bars(self, symbol: str, start: datetime, end: datetime, freq: str = "1d") -> list[Bar]:
        sym = rules.normalize_symbol(symbol)
        code = sym.split(".")[0]
        try:
            if freq == "1d":
                df = self.ak.stock_zh_a_hist(
                    symbol=code, period="daily",
                    start_date=start.strftime("%Y%m%d"), end_date=end.strftime("%Y%m%d"),
                    adjust="qfq",
                )
            else:
                period = freq.replace("m", "").replace("min", "")
                df = self.ak.stock_zh_a_hist_min_em(
                    symbol=code, period=period,
                    start_date=start.strftime("%Y-%m-%d %H:%M:%S"),
                    end_date=end.strftime("%Y-%m-%d %H:%M:%S"), adjust="qfq",
                )
        except Exception as e:
            raise RuntimeError(f"akshare 获取 {sym} 历史行情失败: {e}") from e
        if df is None or df.empty:
            return []

        bars: list[Bar] = []
        prev_close: Optional[float] = None
        for rec in df.to_dict("records"):
            try:
                dt = datetime.fromisoformat(str(rec.get("日期") or rec.get("时间")))
            except ValueError:
                dt = datetime.strptime(str(rec.get("日期") or rec.get("时间"))[:19], "%Y-%m-%d %H:%M:%S")
            if freq == "1d" and dt.hour == 0:
                dt = dt.replace(hour=15)
            close = float(rec["收盘"])
            bar = Bar(
                symbol=sym, dt=dt,
                open=float(rec["开盘"]), high=float(rec["最高"]), low=float(rec["最低"]),
                close=close,
                volume=float(rec.get("成交量") or 0.0) * 100.0,  # akshare 成交量单位为手
                amount=float(rec.get("成交额") or 0.0),
                prev_close=prev_close,
            )
            bars.append(bar)
            prev_close = close
        return bars

    def _spot(self):
        now = time.time()
        if self._spot_df is None or now - self._spot_ts > self.spot_ttl:
            try:
                self._spot_df = self.ak.stock_zh_a_spot_em()
            except Exception as e:
                raise RuntimeError(f"akshare 获取实时行情失败: {e}") from e
            self._spot_ts = now
        return self._spot_df

    def get_quote(self, symbol: str) -> Optional[Bar]:
        sym = rules.normalize_symbol(symbol)
        code = sym.split(".")[0]
        df = self._spot()
        row = df[df["代码"].astype(str) == code]
        if row.empty:
            return None
        r = row.iloc[0]
        try:
            price = float(r["最新价"])
            prev_close = float(r["昨收"])
        except (TypeError, ValueError):
            return None
        if price != price or price <= 0:  # NaN 或无效（停牌）
            return None
        return Bar(
            symbol=sym, dt=datetime.now(),
            open=float(r["今开"]), high=float(r["最高"]), low=float(r["最低"]),
            close=price, volume=float(r["成交量"]) * 100.0,
            amount=float(r.get("成交额") or 0.0), prev_close=prev_close,
        )
