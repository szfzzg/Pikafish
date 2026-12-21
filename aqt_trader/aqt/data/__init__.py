"""数据源工厂。"""
from __future__ import annotations

from .akshare_source import AkshareSource
from .base import DataSource
from .csv_source import CsvSource
from .synthetic import SyntheticSource


def create_data_source(name: str, data_dir: str = "data") -> DataSource:
    name = (name or "synthetic").lower()
    if name == "synthetic":
        return SyntheticSource()
    if name == "akshare":
        return AkshareSource()
    if name == "csv":
        return CsvSource(data_dir)
    raise ValueError(f"未知数据源: {name}（可选 synthetic / akshare / csv）")


__all__ = ["DataSource", "SyntheticSource", "AkshareSource", "CsvSource", "create_data_source"]
