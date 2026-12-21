from datetime import datetime

from aqt import rules
from aqt.broker.paper import PaperBroker
from aqt.models import Bar, Order, OrderStatus, OrderType, Side

D1 = datetime(2024, 1, 2, 15, 0)
D2 = datetime(2024, 1, 3, 15, 0)


def make_bar(d=D1, o=100, h=102, l=99, c=101, prev=100, sym="600519.SH"):
    return Bar(sym, d, o, h, l, c, 1_000_000, 100_000_000, prev)


def test_t_plus_1_and_cash_accounting():
    b = PaperBroker(cash=100_000, fill_on_submit=True, slippage_bps=0)
    b.on_bar(make_bar())
    buy = b.submit_order(Order(symbol="600519.SH", side=Side.BUY, qty=100))
    assert buy.status == OrderStatus.FILLED
    assert buy.avg_fill_price == 101
    acc = b.get_account()
    assert acc.positions["600519.SH"].qty == 100
    assert acc.positions["600519.SH"].available_qty == 0  # T+1 当日不可卖

    sell_same_day = b.submit_order(Order(symbol="600519.SH", side=Side.SELL, qty=100))
    assert sell_same_day.status == OrderStatus.REJECTED
    assert "T+1" in sell_same_day.reason

    # 次日开盘前结算 T+1
    b.on_bar(make_bar(d=D2, o=103, h=105, l=102, c=104, prev=101))
    assert acc.positions["600519.SH"].available_qty == 100
    sell = b.submit_order(Order(symbol="600519.SH", side=Side.SELL, qty=100))
    assert sell.status == OrderStatus.FILLED
    assert sell.avg_fill_price == 104
    assert "600519.SH" not in b.get_account().positions

    buy_cost = 101 * 100 + rules.calc_fee(Side.BUY, 101 * 100)
    sell_net = 104 * 100 - rules.calc_fee(Side.SELL, 104 * 100)
    assert round(b.get_account().cash, 2) == round(100_000 - buy_cost + sell_net, 2)
    assert b.get_account().frozen_cash == 0


def test_reject_lot_cash_and_price_band():
    b = PaperBroker(cash=1000, fill_on_submit=True)
    b.on_bar(make_bar())
    o = b.submit_order(Order(symbol="600519.SH", side=Side.BUY, qty=100))
    assert o.status == OrderStatus.REJECTED and "资金不足" in o.reason

    b2 = PaperBroker(cash=100_000, fill_on_submit=True)
    b2.on_bar(make_bar())
    o2 = b2.submit_order(Order(symbol="600519.SH", side=Side.BUY, qty=150))
    assert o2.status == OrderStatus.REJECTED and "100" in o2.reason

    o3 = b2.submit_order(
        Order(symbol="600519.SH", side=Side.BUY, qty=100, price=120, order_type=OrderType.LIMIT)
    )
    assert o3.status == OrderStatus.REJECTED and "涨跌停" in o3.reason
    assert b2.get_account().frozen_cash == 0


def test_one_word_limit_up_cannot_buy():
    b = PaperBroker(cash=100_000, fill_on_submit=True)
    b.on_bar(Bar("600519.SH", D1, 110, 110, 110, 110, 1_000_000, 1e8, 100.0))
    o = b.submit_order(Order(symbol="600519.SH", side=Side.BUY, qty=100))
    assert o.status == OrderStatus.REJECTED and "涨停" in o.reason
    assert b.get_account().frozen_cash == 0


def test_limit_order_pending_then_fills_next_bar():
    b = PaperBroker(cash=100_000, fill_on_submit=False, slippage_bps=0)
    b.on_bar(make_bar())
    o = b.submit_order(
        Order(symbol="600519.SH", side=Side.BUY, qty=100, price=98, order_type=OrderType.LIMIT)
    )
    assert o.status == OrderStatus.SUBMITTED
    assert b.get_account().frozen_cash > 0

    # 次日最低价 97 触及 98，以 98 成交
    b.on_bar(make_bar(d=D2, o=99, h=100, l=97, c=99, prev=101))
    assert o.status == OrderStatus.FILLED
    assert o.avg_fill_price == 98
    assert b.get_account().frozen_cash == 0


def test_pending_sell_reserves_available_qty():
    b = PaperBroker(cash=100_000, fill_on_submit=False, slippage_bps=0)
    b.on_bar(make_bar())
    b.submit_order(Order(symbol="600519.SH", side=Side.BUY, qty=200))
    b.on_bar(make_bar(d=D2, o=100, h=101, l=99, c=100, prev=101))  # 买入成交
    b.on_bar(make_bar(d=datetime(2024, 1, 4, 15, 0), o=100, h=101, l=99, c=100, prev=100))  # T+1 解冻
    # 挂一笔远高于市价的卖单（不会成交），冻结 100 股
    s1 = b.submit_order(
        Order(symbol="600519.SH", side=Side.SELL, qty=100, price=109, order_type=OrderType.LIMIT)
    )
    assert s1.status == OrderStatus.SUBMITTED
    s2 = b.submit_order(
        Order(symbol="600519.SH", side=Side.SELL, qty=200, price=109, order_type=OrderType.LIMIT)
    )
    assert s2.status == OrderStatus.REJECTED and "可卖数量不足" in s2.reason
    # 撤单后冻结释放
    assert b.cancel_order(s1.order_id)
    s3 = b.submit_order(
        Order(symbol="600519.SH", side=Side.SELL, qty=200, price=109, order_type=OrderType.LIMIT)
    )
    assert s3.status == OrderStatus.SUBMITTED
