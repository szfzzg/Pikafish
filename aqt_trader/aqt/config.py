"""配置加载（YAML，缺省值与文件深合并）。"""
from __future__ import annotations

import copy
from pathlib import Path
from typing import Optional

import yaml

DEFAULT_CONFIG: dict = {
    "strategy": {
        "name": "dual_ma",
        "params": {},
        "symbols": ["600519.SH", "000001.SZ"],
    },
    "risk": {
        "max_position_pct": 0.30,        # 单票市值 / 总资产
        "max_total_position_pct": 0.95,  # 总持仓市值 / 总资产
        "max_order_value": 500000.0,     # 单笔委托金额上限
        "max_orders_per_minute": 10,     # 下单频率限制
        "daily_loss_limit_pct": 0.05,    # 当日亏损上限，触发后禁止开仓
        "min_cash_reserve": 1000.0,      # 最低现金保留
        "blacklist": [],
        "kill_switch_file": "STOP_TRADING",
    },
    "qmt": {
        "userdata_path": "",
        "account_id": "",
        "session_id": None,
        "strategy_name": "aqt",
    },
    "live": {
        "interval": 5.0,
        "allow_outside_hours": False,
    },
    "backtest": {
        "cash": 1000000.0,
        "slippage_bps": 2.0,
    },
    "data": {
        "source": "synthetic",
        "data_dir": "data",
    },
}


def _deep_merge(base: dict, override: dict) -> dict:
    out = copy.deepcopy(base)
    for k, v in (override or {}).items():
        if isinstance(v, dict) and isinstance(out.get(k), dict):
            out[k] = _deep_merge(out[k], v)
        else:
            out[k] = v
    return out


def load_config(path: Optional[str] = None) -> dict:
    cfg = copy.deepcopy(DEFAULT_CONFIG)
    if path:
        p = Path(path)
        if not p.exists():
            raise FileNotFoundError(f"配置文件不存在: {path}")
        with p.open("r", encoding="utf-8") as f:
            cfg = _deep_merge(cfg, yaml.safe_load(f) or {})
    return cfg
