"""命令行入口：aqt doctor / backtest / paper / live / web / list-strategies。"""
from __future__ import annotations

import argparse
import importlib
import json
import logging
import os
import platform
import secrets
import signal
import socket
import sys
import threading
from datetime import datetime
from pathlib import Path
from typing import Optional

from . import __version__, rules
from .backtest import BacktestEngine, save_backtest_result
from .broker.paper import PaperBroker
from .broker.qmt import QmtBroker
from .config import load_config
from .data import create_data_source
from .live import LiveEngine
from .risk import RiskConfig, RiskManager
from .strategy import STRATEGIES, create_strategy
from .web import TradingService, make_server

log = logging.getLogger("aqt")


# ---------------------------------------------------------------------- 工具
def _split_symbols(arg: Optional[str], default: list[str]) -> list[str]:
    items = [s.strip() for s in arg.split(",") if s.strip()] if arg else list(default)
    return [rules.normalize_symbol(s) for s in items]


def _strategy_params(arg: Optional[str], cfg: dict) -> dict:
    params = dict(cfg.get("strategy", {}).get("params") or {})
    if arg:
        params.update(json.loads(arg))
    return params


def _strategy_name(arg: Optional[str], cfg: dict) -> str:
    return (arg or cfg.get("strategy", {}).get("name") or "dual_ma").lower()


def _setup_logging(level: str = "INFO", log_file: Optional[str] = None) -> None:
    handlers: list[logging.Handler] = [logging.StreamHandler()]
    if log_file:
        p = Path(log_file)
        p.parent.mkdir(parents=True, exist_ok=True)
        handlers.append(logging.FileHandler(p, encoding="utf-8"))
    logging.basicConfig(
        level=getattr(logging, level.upper(), logging.INFO),
        format="%(asctime)s %(levelname)s %(name)s: %(message)s",
        handlers=handlers,
        force=True,
    )


def _install_stop(engine: LiveEngine) -> None:
    def handler(signum, frame):
        log.warning("收到退出信号，正在安全停止（等待当前轮询结束）...")
        engine.stop()

    signal.signal(signal.SIGINT, handler)
    signal.signal(signal.SIGTERM, handler)


def _pct(x: float) -> str:
    return f"{x * 100:.2f}%"


# ---------------------------------------------------------------------- doctor
def _cmd_doctor(args, cfg: dict) -> int:
    print(f"aqt {__version__}")
    print(f"Python : {sys.version.split()[0]} ({sys.executable})")
    print(f"系统   : {platform.system()} {platform.release()}")
    print("依赖检查:")
    for mod in ("pandas", "yaml", "akshare", "xtquant", "pytest"):
        try:
            m = importlib.import_module(mod)
            print(f"  [OK]   {mod} {getattr(m, '__version__', '')}")
        except Exception as e:
            hint = "（实盘必需，由 QMT 终端自带）" if mod == "xtquant" else ""
            print(f"  [MISS] {mod}: {e} {hint}")
    qcfg = cfg.get("qmt", {})
    path = qcfg.get("userdata_path") or ""
    print("QMT 配置:")
    print(f"  userdata_path: {path or '未配置'}" + (" [存在]" if path and Path(path).exists() else ""))
    print(f"  account_id   : {qcfg.get('account_id') or '未配置'}")
    print(f"实盘环境变量 AQT_LIVE_TRADING: {os.environ.get('AQT_LIVE_TRADING', '未设置')}")
    print(f"风控参数: {json.dumps(cfg.get('risk', {}), ensure_ascii=False)}")
    return 0


# ---------------------------------------------------------------------- backtest
def _cmd_backtest(args, cfg: dict) -> int:
    _setup_logging("DEBUG" if args.verbose else "WARNING")
    symbols = _split_symbols(args.symbols, cfg["strategy"]["symbols"])
    strategy = create_strategy(_strategy_name(args.strategy, cfg), _strategy_params(args.params, cfg))
    source_name = (args.source or cfg["data"]["source"]).lower()
    data_dir = args.data_dir or cfg["data"]["data_dir"]
    source = create_data_source(source_name, data_dir)

    start = datetime.strptime(args.start, "%Y-%m-%d")
    end = datetime.strptime(args.end, "%Y-%m-%d").replace(hour=23, minute=59, second=59)
    data = {}
    for sym in symbols:
        bars = source.get_bars(sym, start, end)
        if not bars:
            print(f"[警告] {sym} 在 {args.start}~{args.end} 无行情数据，已跳过")
            continue
        data[sym] = bars
    if not data:
        print("错误：没有可用行情数据", file=sys.stderr)
        return 1

    cash = args.cash if args.cash is not None else float(cfg["backtest"]["cash"])
    slippage_bps = args.slippage_bps if args.slippage_bps is not None else float(cfg["backtest"]["slippage_bps"])
    out_dir = Path(args.output)
    risk = None
    if not args.no_risk:
        out_dir.mkdir(parents=True, exist_ok=True)
        risk = RiskManager(RiskConfig.from_dict(cfg["risk"]), state_dir=str(out_dir))

    engine = BacktestEngine(data, strategy, cash=cash, risk=risk, slippage_bps=slippage_bps)
    result = engine.run()
    save_backtest_result(result, out_dir)

    m = result["metrics"]
    print("=" * 60)
    print(f"回测完成  策略={strategy.name}  参数={strategy.params}")
    print(f"标的={','.join(result['symbols'])}  区间={result['start'][:10]} ~ {result['end'][:10]}")
    print(f"初始资金 : {m['initial_cash']:,.2f}   期末权益 : {m['final_equity']:,.2f}")
    print(f"总收益率 : {_pct(m['total_return'])}   年化收益 : {_pct(m['annual_return'])}")
    print(f"最大回撤 : {_pct(m['max_drawdown'])}   夏普比率 : {m['sharpe']:.2f}   年化波动 : {_pct(m['annual_volatility'])}")
    print(f"成交笔数 : {m['trade_count']}   胜率(卖出) : {_pct(m['win_rate'])}   手续费 : {m['total_fee']:,.2f}")
    print(f"已实现盈亏: {m['total_realized_pnl']:,.2f}   期末持仓市值: {m['final_market_value']:,.2f}")
    print(f"输出文件 : {out_dir / 'result.json'} / equity.csv / trades.csv")
    print("=" * 60)
    return 0


# ---------------------------------------------------------------------- paper
def _cmd_paper(args, cfg: dict) -> int:
    _setup_logging("DEBUG" if args.verbose else "INFO", args.log_file)
    symbols = _split_symbols(args.symbols, cfg["strategy"]["symbols"])
    strategy = create_strategy(_strategy_name(args.strategy, cfg), _strategy_params(args.params, cfg))
    source_name = (args.source or cfg["data"]["source"]).lower()
    data_dir = args.data_dir or cfg["data"]["data_dir"]
    source = create_data_source(source_name, data_dir)

    cash = args.cash if args.cash is not None else float(cfg["backtest"]["cash"])
    broker = PaperBroker(cash=cash, fill_on_submit=True, slippage_bps=float(cfg["backtest"]["slippage_bps"]))
    risk = None
    if not args.no_risk:
        risk = RiskManager(RiskConfig.from_dict(cfg["risk"]), state_dir=args.state_dir)
    interval = args.interval if args.interval is not None else float(cfg["live"]["interval"])
    allow_outside = bool(
        args.allow_outside_hours or cfg["live"].get("allow_outside_hours") or source_name == "synthetic"
    )

    engine = LiveEngine(
        broker, source, symbols, strategy,
        interval=interval, duration=args.duration or None, risk=risk,
        state_dir=args.state_dir, allow_outside_hours=allow_outside,
    )
    _install_stop(engine)
    print(f"模拟盘启动: 策略={strategy.name} 标的={symbols} 数据源={source_name} 初始资金={cash:,.2f}")
    print(f"状态文件: {Path(args.state_dir) / 'state.json'}  （Ctrl+C 安全退出）")
    if allow_outside:
        print("[提示] 已允许非交易时段运行（离线演示/联调）")
    engine.run()
    acc = broker.get_account()
    print("=" * 60)
    print("模拟盘结束  账户概况:")
    print(json.dumps(acc.to_dict(), ensure_ascii=False, indent=2))
    print("=" * 60)
    return 0


# ---------------------------------------------------------------------- live
def _cmd_live(args, cfg: dict) -> int:
    if not args.confirm_live or os.environ.get("AQT_LIVE_TRADING") != "1":
        print(
            "拒绝启动实盘：实盘会动用真实资金。\n"
            "请确认已完成以下准备后，同时满足两个条件再启动：\n"
            "  1) 命令行加 --confirm-live\n"
            "  2) 设置环境变量 AQT_LIVE_TRADING=1\n"
            "建议先运行 `aqt paper` 验证策略与参数。",
            file=sys.stderr,
        )
        return 2

    _setup_logging("DEBUG" if args.verbose else "INFO", args.log_file)
    symbols = _split_symbols(args.symbols, cfg["strategy"]["symbols"])
    strategy = create_strategy(_strategy_name(args.strategy, cfg), _strategy_params(args.params, cfg))

    source_name = (args.source or cfg["data"]["source"]).lower()
    if source_name == "synthetic" and not args.source:
        source_name = "akshare"
    source = create_data_source(source_name, args.data_dir or cfg["data"]["data_dir"])

    qcfg = cfg.get("qmt", {})
    try:
        broker = QmtBroker(
            userdata_path=args.qmt_path or qcfg.get("userdata_path", ""),
            account_id=args.account_id or qcfg.get("account_id", ""),
            session_id=qcfg.get("session_id"),
            strategy_name=qcfg.get("strategy_name", "aqt"),
        )
    except ValueError as e:
        print(f"配置错误: {e}", file=sys.stderr)
        return 1

    risk = RiskManager(RiskConfig.from_dict(cfg["risk"]), state_dir=args.state_dir)
    interval = args.interval if args.interval is not None else float(cfg["live"]["interval"])
    allow_outside = bool(args.allow_outside_hours or cfg["live"].get("allow_outside_hours"))
    engine = LiveEngine(
        broker, source, symbols, strategy,
        interval=interval, duration=args.duration or None, risk=risk,
        state_dir=args.state_dir, allow_outside_hours=allow_outside,
    )
    _install_stop(engine)
    print("=" * 60)
    print(f"[实盘] broker=QMT(中金财富) 策略={strategy.name} 参数={strategy.params}")
    print(f"[实盘] 标的={symbols} 行情源={source_name} 资金账号={broker.account_id}")
    print(f"[实盘] 风控={json.dumps(cfg.get('risk', {}), ensure_ascii=False)}")
    print(f"[实盘] 紧急停止：在 {Path(args.state_dir).resolve()} 下创建 STOP_TRADING 文件")
    print("=" * 60)
    try:
        engine.run()
    except RuntimeError as e:
        print(f"启动失败: {e}", file=sys.stderr)
        return 1
    print("实盘引擎已退出，账户状态见 state/state.json")
    return 0


# ---------------------------------------------------------------------- web（手机控制台）
def _lan_ips() -> list[str]:
    ips: set[str] = set()
    try:
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        s.connect(("8.8.8.8", 80))
        ips.add(s.getsockname()[0])
        s.close()
    except OSError:
        pass
    try:
        for info in socket.getaddrinfo(socket.gethostname(), None, socket.AF_INET):
            ips.add(info[4][0])
    except OSError:
        pass
    return sorted(ip for ip in ips if not ip.startswith("127."))


def _cmd_web(args, cfg: dict) -> int:
    if args.mode == "live":
        if not args.confirm_live or os.environ.get("AQT_LIVE_TRADING") != "1":
            print(
                "拒绝以实盘模式启动 Web 控制台：\n"
                "  需同时传 --confirm-live 并设置环境变量 AQT_LIVE_TRADING=1。\n"
                "  可先用 --mode paper 验证手机端操作流程。",
                file=sys.stderr,
            )
            return 2

    _setup_logging("DEBUG" if args.verbose else "INFO", args.log_file)
    token = args.token
    token_file = None
    if not token:
        token = secrets.token_urlsafe(12)
        token_file = Path(args.state_dir) / "web_token.txt"
        token_file.parent.mkdir(parents=True, exist_ok=True)
        token_file.write_text(token + "\n", encoding="utf-8")
        try:
            os.chmod(token_file, 0o600)
        except OSError:
            pass

    try:
        service = TradingService(
            cfg, mode=args.mode, token=token, state_dir=args.state_dir,
            cash=args.cash, source=args.source, interval=args.interval,
        )
    except Exception as e:
        print(f"启动失败: {e}", file=sys.stderr)
        return 1

    server = make_server(service, args.host, args.port)
    port = server.server_address[1]

    def _stop(signum, frame):
        threading.Thread(target=server.shutdown, daemon=True).start()

    signal.signal(signal.SIGINT, _stop)
    signal.signal(signal.SIGTERM, _stop)

    print("=" * 62)
    print(f"AQT 手机控制台已启动（模式：{'实盘 QMT' if args.mode == 'live' else '模拟盘'}）")
    if args.host in ("0.0.0.0", "::"):
        print(f"本机访问 : http://127.0.0.1:{port}")
        for ip in _lan_ips():
            print(f"手机访问 : http://{ip}:{port}   （手机与电脑需在同一局域网）")
    else:
        print(f"访问地址 : http://{args.host}:{port}")
    print(f"访问 Token: {token}")
    if token_file:
        print(f"Token 已保存到: {token_file}")
    print("安卓 App : 安装 APK 后填写上面的地址与 Token（见 README「安卓 App」）")
    print("安全提示 : 仅限可信局域网使用；远程访问请使用 Tailscale/WireGuard 等 VPN，勿直接映射公网")
    print("按 Ctrl+C 安全退出")
    print("=" * 62, flush=True)

    try:
        server.serve_forever(poll_interval=0.5)
    finally:
        server.server_close()
        service.shutdown()
    return 0


# ---------------------------------------------------------------------- 其他
def _cmd_list_strategies(args, cfg: dict) -> int:
    for name, cls in STRATEGIES.items():
        print(f"{name:12s} {cls.__doc__ or ''}".strip())
        print(f"             默认参数: {cls.default_params}")
    return 0


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        prog="aqt",
        description="A股量化交易框架：回测 / 模拟盘 / 中金财富 QMT 实盘 / 手机控制台",
    )
    p.add_argument("-v", "--verbose", action="store_true", help="输出调试日志")
    p.add_argument("--version", action="version", version=f"aqt {__version__}")
    sub = p.add_subparsers(dest="command", required=True)

    sub.add_parser("doctor", help="检查运行环境与依赖")
    sub.add_parser("list-strategies", help="列出内置策略及参数")

    bt = sub.add_parser("backtest", help="历史回测")
    bt.add_argument("--config", default=None, help="YAML 配置文件路径")
    bt.add_argument("--strategy", default=None, help="策略名（默认取配置）")
    bt.add_argument("--params", default=None, help='策略参数 JSON，如 \'{"short":5,"long":20}\'')
    bt.add_argument("--symbols", default=None, help="逗号分隔股票代码，如 600519.SH,000001.SZ")
    bt.add_argument("--start", default="2024-01-01")
    bt.add_argument("--end", default="2024-12-31")
    bt.add_argument("--source", default=None, choices=["synthetic", "akshare", "csv"])
    bt.add_argument("--data-dir", default=None)
    bt.add_argument("--cash", type=float, default=None)
    bt.add_argument("--slippage-bps", type=float, default=None)
    bt.add_argument("--output", default="output/backtest")
    bt.add_argument("--no-risk", action="store_true", help="关闭事前风控（不推荐）")

    pp = sub.add_parser("paper", help="模拟盘（本地撮合，实时行情驱动）")
    pp.add_argument("--config", default=None)
    pp.add_argument("--strategy", default=None)
    pp.add_argument("--params", default=None)
    pp.add_argument("--symbols", default=None)
    pp.add_argument("--source", default=None, choices=["synthetic", "akshare", "csv"])
    pp.add_argument("--data-dir", default=None)
    pp.add_argument("--cash", type=float, default=None)
    pp.add_argument("--interval", type=float, default=None, help="行情轮询间隔秒数")
    pp.add_argument("--duration", type=float, default=0, help="运行时长（秒），0 表示直到手动停止")
    pp.add_argument("--state-dir", default="state")
    pp.add_argument("--log-file", default=None)
    pp.add_argument("--no-risk", action="store_true")
    pp.add_argument("--allow-outside-hours", action="store_true", help="非交易时段也运行（仅联调/演示）")

    lv = sub.add_parser("live", help="实盘（中金财富 QMT 极简模式）")
    lv.add_argument("--config", default=None)
    lv.add_argument("--broker", default="qmt", choices=["qmt"])
    lv.add_argument("--strategy", default=None)
    lv.add_argument("--params", default=None)
    lv.add_argument("--symbols", default=None)
    lv.add_argument("--source", default=None, choices=["synthetic", "akshare", "csv"])
    lv.add_argument("--data-dir", default=None)
    lv.add_argument("--interval", type=float, default=None)
    lv.add_argument("--duration", type=float, default=0)
    lv.add_argument("--state-dir", default="state")
    lv.add_argument("--log-file", default=None)
    lv.add_argument("--qmt-path", default=None, help="QMT userdata_mini 目录")
    lv.add_argument("--account-id", default=None, help="资金账号")
    lv.add_argument("--allow-outside-hours", action="store_true")
    lv.add_argument("--confirm-live", action="store_true", help="确认使用真实资金下单")

    wb = sub.add_parser("web", help="启动手机控制台（浏览器 / 安卓 App 后端）")
    wb.add_argument("--config", default=None)
    wb.add_argument("--host", default="0.0.0.0")
    wb.add_argument("--port", type=int, default=8765)
    wb.add_argument("--mode", default="paper", choices=["paper", "live"])
    wb.add_argument("--token", default=None, help="访问 Token，留空自动生成并保存到 state/web_token.txt")
    wb.add_argument("--state-dir", default="state")
    wb.add_argument("--cash", type=float, default=None)
    wb.add_argument("--source", default=None, choices=["synthetic", "akshare", "csv"])
    wb.add_argument("--interval", type=float, default=None)
    wb.add_argument("--log-file", default=None)
    wb.add_argument("--confirm-live", action="store_true", help="实盘模式必须确认")
    return p


def main(argv: Optional[list[str]] = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    cfg = load_config(getattr(args, "config", None))
    dispatch = {
        "doctor": _cmd_doctor,
        "list-strategies": _cmd_list_strategies,
        "backtest": _cmd_backtest,
        "paper": _cmd_paper,
        "live": _cmd_live,
        "web": _cmd_web,
    }
    return dispatch[args.command](args, cfg)


if __name__ == "__main__":
    sys.exit(main())
