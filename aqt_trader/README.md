# aqt — A股量化交易框架（回测 / 模拟盘 / 中金财富 QMT 实盘）

一套可本地运行的 A 股量化交易软件：统一策略 API，覆盖 **历史回测 → 实时模拟盘 → QMT 实盘下单**，内置 A 股交易规则（T+1、整手、涨跌停、佣金/印花税）和事前风控。

---

## 先看这里：关于「对接中金财富手机 App」

**中金财富手机 App 没有对个人投资者开放的下单 API**，无法（也不应该）通过模拟点击、无障碍服务、抓包等方式去"对接 App"：这类做法违反券商用户协议，存在账号受限、委托失败、资金损失和合规风险，且极不稳定。

合规、稳定的实盘路径是券商面向量化客户提供的 **QMT（迅投）极速策略交易终端 / 极简模式（miniQMT）**，Python 通过官方 `xtquant` 库直接向柜台报单。本项目已内置该适配器（`aqt/broker/qmt.py`），同时提供可离线运行的模拟盘（`PaperBroker`）。

> 中金财富的 QMT / PTrade 等量化终端以客户经理答复为准；若渠道名称不同，只需确认其提供 miniQMT（xtquant）即可使用本项目的 `QmtBroker`。

### 实盘接入步骤（QMT 终端为 Windows 软件）

1. **开通权限**：联系中金财富客户经理 / 营业部，申请开通「量化交易权限」，按监管要求完成**程序化交易报备**（投资者信息、策略类型、交易频率等），签署相关协议。
2. **安装登录终端**：安装「中金财富 QMT 极速策略交易终端」，登录后开启 **极简模式 / miniQMT**。
3. **记录两个参数**：
   - `userdata_path`：QMT 安装目录下的 `userdata_mini` 目录（例如 `D:\中金财富QMT\userdata_mini`）；
   - `account_id`：你的资金账号。
4. **准备 Python 环境**（64 位，建议使用 QMT 自带 Python 或 Python 3.8–3.11）：
   ```bash
   pip install -r requirements.txt
   ```
   `xtquant` 由 QMT 终端自带，**不要 pip 安装**。二选一：
   - 在 QMT 终端自带的 Python 环境中运行本项目；或
   - 把 QMT 安装目录下的 `xtquant` 包所在目录加入 `PYTHONPATH`（常见位置：`<QMT安装目录>\bin.x64\Lib\site-packages` 或 `<QMT安装目录>\Lib\site-packages`）。
5. **配置** `config.yaml` 中的 `qmt.userdata_path`、`qmt.account_id`。
6. **自检**：`python -m aqt doctor` 应显示 `xtquant [OK]`、路径存在。
7. **先模拟盘验证**：`python -m aqt paper ...` 观察信号、仓位、日志是否符合预期。
8. **实盘启动**（双重确认，防止误触）：
   ```bash
   # Windows PowerShell
   $env:AQT_LIVE_TRADING="1"
   python -m aqt live --config config.yaml --strategy dual_ma --symbols 600519.SH --confirm-live
   ```
   建议先用最小仓位（如 100 股）验证委托、回报、撤单链路，再逐步放大。

### 实盘安全机制

- **双重开关**：必须同时传 `--confirm-live` 且设置环境变量 `AQT_LIVE_TRADING=1`，否则拒绝启动。
- **事前风控**：单票仓位、总仓位、单笔金额、下单频率、当日亏损上限、黑名单、最低现金保留（见 `config.yaml` 的 `risk`）。
- **紧急停止**：在 `state` 目录创建 `STOP_TRADING` 文件，引擎在下一轮询即停止并禁止一切委托；也可 `Ctrl+C` 安全退出。
- **状态留痕**：每轮询将账户、持仓、最近委托写入 `state/state.json`，日志可同时写文件（`--log-file logs/live.log`）。
- **默认保守参数**：单票 ≤ 30%、总仓位 ≤ 95%、每分钟 ≤ 10 笔。请勿随意关闭风控。

---

## 功能特性

- **统一策略 API**：`ctx.buy / ctx.sell / ctx.order_target_percent / ctx.history_bars / ctx.position_qty ...`，同一份策略跑回测、模拟盘、实盘。
- **A 股规则引擎**：代码规范化（`600519.SH` / `000001.SZ` / `830799.BJ`）、T+1 可卖限制、100 股整手（清仓零股例外）、主板 10% / 创业板科创板 20% / 北交所 30% / ST 5% 涨跌停、一字板拒单、佣金最低 5 元 + 卖出印花税 + 过户费、滑点。
- **回测**：信号收盘产生、下一根 K 线开盘撮合（无未来函数）；输出 `result.json`、`equity.csv`、`trades.csv`；指标含总收益、年化、最大回撤、夏普、年化波动、Calmar、胜率、手续费。
- **模拟盘**：实时行情驱动、本地撮合、状态持久化，支持 `synthetic / akshare / csv` 数据源。
- **实盘**：`QmtBroker` 基于 `xtquant` 对接 QMT 极简模式，支持限价/市价、撤单、委托状态同步、账户/持仓同步。
- **风控**：见上；回测、模拟盘、实盘共用。
- **内置策略**：`dual_ma`（双均线）、`grid`（网格），易于扩展。

## 项目结构

```
aqt_trader/
├── aqt/
│   ├── cli.py              # 命令行：doctor / backtest / paper / live / list-strategies
│   ├── config.py           # YAML 配置与默认值
│   ├── models.py           # Bar / Order / Position / Account
│   ├── rules.py            # A股规则：代码、涨跌停、手数、费用、时段
│   ├── risk.py             # 事前风控 + 紧急停止开关
│   ├── context.py          # 策略上下文（统一下单/查询 API）
│   ├── backtest.py         # 回测引擎 + 指标 + 结果导出
│   ├── live.py             # 实盘/模拟盘运行引擎
│   ├── broker/
│   │   ├── base.py         # 券商抽象接口
│   │   ├── paper.py        # 模拟撮合（T+1/涨跌停/费用）
│   │   └── qmt.py          # 中金财富 QMT（xtquant）实盘适配器
│   ├── data/
│   │   ├── synthetic.py    # 离线合成行情（可复现，用于演示/测试）
│   │   ├── akshare_source.py # AKShare 免费行情
│   │   └── csv_source.py   # 本地 CSV 行情
│   └── strategy/
│       ├── base.py         # 策略基类
│       ├── dual_ma.py      # 双均线
│       └── grid.py         # 网格
├── tests/                  # 22 项单元/集成测试
├── config.yaml
└── requirements.txt
```

## 快速开始

```bash
cd aqt_trader
pip install -r requirements.txt

# 1. 环境自检
python -m aqt doctor

# 2. 跑测试（无需网络）
python -m pytest -q

# 3. 离线回测（合成行情，无需网络）
python -m aqt backtest --strategy dual_ma \
  --symbols 600519.SH,000001.SZ --start 2024-01-01 --end 2024-12-31 \
  --source synthetic --cash 1000000 --output output/backtest

# 4. 真实历史数据回测（需网络 + pip install akshare）
python -m aqt backtest --strategy dual_ma \
  --symbols 600519.SH,000001.SZ --start 2024-01-01 --end 2024-12-31 \
  --source akshare --config config.yaml --output output/backtest_ak

# 5. 模拟盘（离线演示：合成行情，运行 60 秒）
python -m aqt paper --strategy dual_ma --symbols 600519.SH \
  --source synthetic --interval 1 --duration 60 --state-dir state

# 模拟盘（实时行情，交易时段运行；非交易时段自动休眠等待）
python -m aqt paper --strategy grid --symbols 000001.SZ \
  --source akshare --config config.yaml --interval 5 --state-dir state --log-file logs/paper.log

# 6. 实盘（中金财富 QMT，务必先完成 README 前置步骤并小资金验证）
export AQT_LIVE_TRADING=1        # Windows PowerShell: $env:AQT_LIVE_TRADING="1"
python -m aqt live --config config.yaml --strategy dual_ma \
  --symbols 600519.SH --confirm-live --state-dir state --log-file logs/live.log
```

常用参数：`--params '{"short":5,"long":20,"position_pct":0.25}'`、`--duration 秒`、`--no-risk`（仅调试，不建议）、`--allow-outside-hours`（仅联调）、`list-strategies`。

## 配置说明（config.yaml）

| 配置项 | 说明 |
| --- | --- |
| `strategy.name / params / symbols` | 默认策略、参数、标的 |
| `risk.max_position_pct` | 单票市值 / 总资产上限 |
| `risk.max_total_position_pct` | 总持仓 / 总资产上限 |
| `risk.max_order_value` | 单笔委托金额上限（元） |
| `risk.max_orders_per_minute` | 每分钟最多委托笔数 |
| `risk.daily_loss_limit_pct` | 当日亏损达到该比例后禁止开仓（卖出仍允许） |
| `risk.min_cash_reserve` | 最低保留现金 |
| `risk.blacklist` | 禁止买入的标的 |
| `risk.kill_switch_file` | 紧急停止文件名（放在 state 目录，存在即停止） |
| `qmt.userdata_path` | QMT `userdata_mini` 目录 |
| `qmt.account_id` | 资金账号 |
| `live.interval` | 行情轮询间隔（秒） |
| `backtest.cash / slippage_bps` | 初始资金 / 滑点（基点） |
| `data.source / data_dir` | `synthetic` / `akshare` / `csv` |

> 注意：`dual_ma` 的 `position_pct` 必须 ≤ `risk.max_position_pct`，且对应委托金额 ≤ `risk.max_order_value`，否则会被风控拒绝（日志会打印原因）。示例默认值（0.25 / 0.30 / 50 万）在 100 万本金下可直接运行。

## 编写自己的策略

```python
from aqt.strategy.base import Strategy

class BreakoutStrategy(Strategy):
    name = "breakout"
    default_params = {"lookback": 20, "position_pct": 0.25}

    def on_bar(self, ctx, bar):
        bars = ctx.history_bars(bar.symbol, self.params["lookback"] + 1)
        if len(bars) < self.params["lookback"] + 1:
            return
        prev_high = max(b.high for b in bars[:-1])
        if bar.close > prev_high and ctx.position_qty(bar.symbol) == 0:
            ctx.order_target_percent(bar.symbol, self.params["position_pct"], reason="突破")
        elif ctx.position_qty(bar.symbol) > 0 and bar.close < min(b.low for b in bars[:-1]):
            ctx.sell(bar.symbol, ctx.available_qty(bar.symbol), reason="跌破")
```

在 `aqt/strategy/__init__.py` 的 `STRATEGIES` 中注册后即可通过 `--strategy breakout` 使用。
策略内可用 API：`ctx.buy(symbol, qty, price=None, reason="")`（`price=None` 为市价单）、`ctx.sell(...)`、`ctx.order_target_percent(symbol, pct)`、`ctx.position(symbol)`、`ctx.position_qty(symbol)`、`ctx.available_qty(symbol)`、`ctx.history_bars(symbol, n)`、`ctx.last_price(symbol)`、`ctx.cash`、`ctx.equity`、`ctx.cancel_all()`、`ctx.log(...)`。

## 扩展其他券商

实现 `aqt/broker/base.py` 的 `Broker` 接口（`connect / get_account / get_positions / submit_order / cancel_order / poll`）并在 CLI 中接入即可。例如恒生 PTrade 通常在券商服务器端运行策略，需要按其 SDK 改写 `submit_order` 与查询方法；任何渠道都应确认券商已为你开通对应权限。

## 回测假设与局限

- 日线信号在收盘产生，次一根 K 线开盘价撮合；限价单若下一根 K 线区间触及则成交，否则继续挂单直至成交或回测结束撤销。
- 模拟整笔成交，不模拟部分成交、排队、集合竞价、停牌、分红送转与复权细节（akshare 使用前复权数据）；节假日按工作日近似。
- 卖出可卖数量遵循 T+1；涨跌停按昨收计算（ST 需通过 `PaperBroker(is_st=True)` 手动指定）。
- 回测结果不代表未来收益。

## 合规与风险提示

- 本软件为技术框架，不构成任何投资建议。实盘交易风险由使用者自行承担。
- 使用程序化交易前，请按中国证监会及沪深北交易所的**程序化交易管理规定/实施细则**，通过券商完成程序化交易报告，并遵守报告信息变更、异常交易监控、高频交易额外要求等规定。
- 请仅使用券商官方授权的量化接口；不要使用外挂、模拟点击、破解等方式接入交易客户端或手机 App。
- 策略上线前请在模拟盘充分验证；实盘建议从小资金开始，并保持风控与紧急停止开关可用。

## 测试

```bash
python -m pytest -q
# 22 passed
```

覆盖：代码/涨跌停/手数/费用/时段规则、模拟盘 T+1 与资金冻结、一字涨停拒单、挂单撮合、卖出股数冻结、风控（仓位/频率/当日亏损/黑名单/紧急停止）、双均线与网格回测、实盘引擎下单与状态持久化、CLI 端到端。
