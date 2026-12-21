"""回测引擎：信号在 bar 收盘产生，下一根 bar 开盘撮合（无未来函数），复用模拟盘撮合与风控。"""
from __future__ import annotations

import csv
import json
import math
import statistics
from collections import deque
from datetime import datetime
from pathlib import Path
from typing import Optional

from .broker.paper import PaperBroker
from .context import StrategyContext
from .models import Bar, Order
from .risk import RiskManager
from .strategy.base import Strategy


def _order_to_dict(o: Order) -> dict:
    return {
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
        "created_at": str(o.created_at) if o.created_at else None,
        "updated_at": str(o.updated_at) if o.updated_at else None,
    }


class BacktestEngine:
    def __init__(
        self,
        data: dict[str, list[Bar]],
        strategy: Strategy,
        cash: float = 1_000_000.0,
        risk: Optional[RiskManager] = None,
        slippage_bps: float = 2.0,
        max_history: int = 500,
    ):
        if not data:
            raise ValueError("回测数据为空")
        self.data = data
        self.strategy = strategy
        self.initial_cash = float(cash)
        self.broker = PaperBroker(
            cash=cash, fill_on_submit=False, slippage_bps=slippage_bps
        )
        self.risk = risk
        self.history: dict[str, deque] = {s: deque(maxlen=max_history) for s in data}
        self.ctx = StrategyContext(self.broker, list(data.keys()), self.history, risk=risk)

    def _snapshot(self, dt: datetime) -> dict:
        acc = self.broker.get_account()
        equity = acc.equity()
        return {
            "dt": dt.isoformat(),
            "equity": round(equity, 2),
            "cash": round(acc.cash, 2),
            "market_value": round(acc.market_value(), 2),
            "position_pct": round(acc.market_value() / equity, 4) if equity > 0 else 0.0,
        }

    def run(self) -> dict:
        timeline = sorted({b.dt for bars in self.data.values() for b in bars})
        if not timeline:
            raise ValueError("回测区间内没有行情数据")
        index = {s: {b.dt: b for b in bars} for s, bars in self.data.items()}
        equity_curve: list[dict] = []

        self.ctx.now = timeline[0]
        self.strategy.on_start(self.ctx)

        for dt in timeline:
            self.ctx.now = dt
            # 1) 先推送行情：撮合上一根 bar 产生的挂单（按本 bar 开盘价），并更新历史
            for sym in self.data:
                bar = index[sym].get(dt)
                if bar is None:
                    continue
                self.broker.on_bar(bar)
                self.history[sym].append(bar)
            # 2) 策略决策（产生的委托在下一根 bar 撮合）
            for sym in self.data:
                bar = index[sym].get(dt)
                if bar is None:
                    continue
                self.strategy.on_bar(self.ctx, bar)
            # 3) 盯市
            equity_curve.append(self._snapshot(dt))

        self.strategy.on_stop(self.ctx)
        self.broker.cancel_all()

        trades = list(self.broker.trades)
        metrics = compute_metrics(equity_curve, trades, self.initial_cash)
        return {
            "strategy": self.strategy.name,
            "params": self.strategy.params,
            "symbols": list(self.data.keys()),
            "start": timeline[0].isoformat(),
            "end": timeline[-1].isoformat(),
            "metrics": metrics,
            "equity_curve": equity_curve,
            "trades": trades,
            "orders": [_order_to_dict(o) for o in self.broker.get_orders()],
        }


def compute_metrics(equity_curve: list[dict], trades: list[dict], initial_cash: float) -> dict:
    if not equity_curve:
        return {"initial_cash": initial_cash, "final_equity": initial_cash}
    eq = [p["equity"] for p in equity_curve]
    final = eq[-1]
    total_return = final / initial_cash - 1 if initial_cash else 0.0
    n = len(eq)
    annual_return = (1 + total_return) ** (252 / n) - 1 if n > 0 and total_return > -1 else -1.0

    peak = eq[0]
    mdd = 0.0
    for v in eq:
        peak = max(peak, v)
        if peak > 0:
            mdd = max(mdd, 1 - v / peak)

    rets = [eq[i] / eq[i - 1] - 1 for i in range(1, n) if eq[i - 1] > 0]
    if len(rets) > 1:
        mean = statistics.fmean(rets)
        sd = statistics.stdev(rets)
        sharpe = mean / sd * math.sqrt(252) if sd > 0 else 0.0
        vol = sd * math.sqrt(252)
    else:
        sharpe = 0.0
        vol = 0.0

    sells = [t for t in trades if t["side"] == "SELL"]
    wins = [t for t in sells if t["realized_pnl"] > 0]
    last = equity_curve[-1]
    return {
        "initial_cash": round(initial_cash, 2),
        "final_equity": round(final, 2),
        "final_cash": last["cash"],
        "final_market_value": last["market_value"],
        "total_return": round(total_return, 6),
        "annual_return": round(annual_return, 6),
        "max_drawdown": round(mdd, 6),
        "sharpe": round(sharpe, 4),
        "annual_volatility": round(vol, 6),
        "calmar": round(annual_return / mdd, 4) if mdd > 0 else 0.0,
        "trade_count": len(trades),
        "sell_count": len(sells),
        "win_rate": round(len(wins) / len(sells), 4) if sells else 0.0,
        "total_fee": round(sum(t["fee"] for t in trades), 2),
        "total_realized_pnl": round(sum(t["realized_pnl"] for t in trades), 2),
        "trading_days": n,
    }


def save_backtest_result(result: dict, out_dir: str | Path) -> Path:
    out = Path(out_dir)
    out.mkdir(parents=True, exist_ok=True)

    with (out / "result.json").open("w", encoding="utf-8") as f:
        json.dump(
            {
                "strategy": result["strategy"],
                "params": result["params"],
                "symbols": result["symbols"],
                "start": result["start"],
                "end": result["end"],
                "metrics": result["metrics"],
                "orders": result["orders"],
            },
            f, ensure_ascii=False, indent=2,
        )

    with (out / "equity.csv").open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=["dt", "equity", "cash", "market_value", "position_pct"])
        writer.writeheader()
        writer.writerows(result["equity_curve"])

    trade_fields = ["dt", "symbol", "side", "qty", "price", "amount", "fee", "realized_pnl", "order_id", "reason"]
    with (out / "trades.csv").open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=trade_fields, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(result["trades"])
    return out
