/* AQT 手机控制台前端：纯原生 JS，无外部依赖 */
(function () {
  'use strict';

  var TOKEN_KEY = 'aqt_token';
  var state = {
    token: localStorage.getItem(TOKEN_KEY) || '',
    status: null,
    config: null,
    activeTab: 'overview',
    pollTimer: null,
    modalOk: null,
  };

  var $ = function (id) { return document.getElementById(id); };

  // ---------------------------------------------------------------- 工具
  function fmtMoney(v) {
    if (v === null || v === undefined || isNaN(v)) return '--';
    return Number(v).toLocaleString('zh-CN', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
  }
  function fmtPct(v) {
    if (v === null || v === undefined || isNaN(v)) return '--';
    return (Number(v) * 100).toFixed(2) + '%';
  }
  function esc(s) {
    return String(s === null || s === undefined ? '' : s)
      .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
  }
  function toast(msg, isError) {
    var el = $('toast');
    el.textContent = msg;
    el.className = 'toast' + (isError ? ' error' : '');
    el.classList.remove('hidden');
    clearTimeout(toast._t);
    toast._t = setTimeout(function () { el.classList.add('hidden'); }, 2600);
  }
  function showModal(title, bodyHtml, onOk, okText) {
    $('modalTitle').textContent = title;
    $('modalBody').innerHTML = bodyHtml;
    $('modalOk').textContent = okText || '确认';
    $('modal').classList.remove('hidden');
    state.modalOk = onOk;
  }
  function hideModal() {
    $('modal').classList.add('hidden');
    state.modalOk = null;
  }

  // ---------------------------------------------------------------- API
  function api(path, opts) {
    opts = opts || {};
    var headers = { 'Content-Type': 'application/json' };
    if (state.token) headers['X-Auth-Token'] = state.token;
    return fetch(path, {
      method: opts.method || 'GET',
      headers: headers,
      body: opts.body ? JSON.stringify(opts.body) : undefined,
    }).then(function (res) {
      return res.json().catch(function () { return {}; }).then(function (data) {
        if (res.status === 401) {
          showLogin('登录已失效，请重新输入 Token');
          throw new Error(data.error || '未授权');
        }
        if (!res.ok) throw new Error(data.error || ('请求失败 (' + res.status + ')'));
        return data;
      });
    });
  }

  // ---------------------------------------------------------------- 登录
  function showLogin(msg) {
    stopPolling();
    $('appView').classList.add('hidden');
    $('loginView').classList.remove('hidden');
    $('loginErr').textContent = msg || '';
    $('loginToken').value = '';
    if (msg) setTimeout(function () { $('loginToken').focus(); }, 100);
  }
  function doLogin() {
    var token = $('loginToken').value.trim();
    if (!token) { $('loginErr').textContent = '请输入 Token'; return; }
    state.token = token;
    $('loginErr').textContent = '';
    api('/api/login', { method: 'POST', body: { token: token } }).then(function () {
      localStorage.setItem(TOKEN_KEY, token);
      enterApp();
    }).catch(function (e) {
      state.token = '';
      localStorage.removeItem(TOKEN_KEY);
      $('loginErr').textContent = e.message || 'Token 错误';
    });
  }

  function enterApp() {
    $('loginView').classList.add('hidden');
    $('appView').classList.remove('hidden');
    loadConfig();
    refreshStatus();
    startPolling();
  }

  // ---------------------------------------------------------------- 轮询
  function startPolling() {
    stopPolling();
    state.pollTimer = setInterval(function () {
      refreshStatus();
      if (state.activeTab === 'orders') { refreshOrders(); refreshTrades(); }
      if (state.activeTab === 'logs') { refreshLogs(true); }
    }, 2000);
  }
  function stopPolling() {
    if (state.pollTimer) { clearInterval(state.pollTimer); state.pollTimer = null; }
  }

  function refreshStatus() {
    return api('/api/status').then(function (data) {
      state.status = data;
      renderStatus(data);
    }).catch(function (e) {
      if (state.token) {
        $('connDot').className = 'dot off';
      }
    });
  }

  // ---------------------------------------------------------------- 渲染总览
  function renderStatus(s) {
    var acc = s.account || {};
    var modeEl = $('modeBadge');
    modeEl.textContent = s.mode === 'live' ? '实盘' : '模拟盘';
    modeEl.className = 'badge ' + (s.mode === 'live' ? 'live' : 'paper');
    $('connDot').className = 'dot on' + (s.connection_error ? ' off' : '');
    $('clock').textContent = (s.server_time || '').slice(11, 19);

    $('equity').textContent = fmtMoney(acc.equity);
    $('cash').textContent = fmtMoney(acc.available_cash);
    $('mv').textContent = fmtMoney(acc.market_value);
    var pnl = s.risk && s.risk.daily_pnl_pct !== undefined ? s.risk.daily_pnl_pct : 0;
    var pnlEl = $('dailyPnl');
    pnlEl.textContent = fmtPct(pnl);
    pnlEl.className = 'val ' + (pnl > 0 ? 'up' : (pnl < 0 ? 'down' : ''));

    var running = !!s.running;
    var eng = s.engine || {};
    var stateEl = $('engineState');
    stateEl.textContent = running ? '运行中' : '未运行';
    stateEl.className = 'pill ' + (running ? 'run' : '');
    $('engineInfo').textContent = running
      ? (eng.strategy + ' · ' + (eng.symbols || []).join(',') + ' · ' + (s.started_at || '').slice(11, 19) + ' 启动')
      : '';
    $('engineDetail').textContent = running ? JSON.stringify(s.engine, null, 2) : '未运行';
    $('startBtn').disabled = running;
    $('stopBtn').disabled = !running;

    var killOn = !!(s.risk && s.risk.kill_switch);
    $('killState').textContent = killOn ? '已触发' : '未触发';
    $('killState').className = 'pill ' + (killOn ? 'danger' : 'ok');
    var killBtn = $('killBtn');
    killBtn.textContent = killOn ? '解除紧急停止' : '开启紧急停止';
    killBtn.className = 'btn block ' + (killOn ? 'ghost' : 'danger');

    renderPositions(acc.positions || []);
    renderChart(s.equity_curve || []);
  }

  function renderPositions(positions) {
    $('posCount').textContent = positions.length ? positions.length + ' 只' : '';
    var box = $('positions');
    if (!positions.length) {
      box.innerHTML = '<div class="empty">暂无持仓</div>';
      return;
    }
    box.innerHTML = positions.map(function (p) {
      var pnl = Number(p.unrealized_pnl || 0);
      var cls = pnl > 0 ? 'up' : (pnl < 0 ? 'down' : '');
      return '<div class="list-item">' +
        '<div class="item-main">' +
          '<div class="item-title">' + esc(p.symbol) + '</div>' +
          '<div class="item-sub">持仓 ' + p.qty + ' 股 · 可卖 ' + p.available_qty +
          ' · 成本 ' + Number(p.avg_cost).toFixed(3) + ' · 现价 ' + Number(p.last_price).toFixed(2) + '</div>' +
        '</div>' +
        '<div class="item-right">' +
          '<div class="' + cls + '" style="font-weight:600">' + fmtMoney(pnl) + '</div>' +
          '<div class="muted small">市值 ' + fmtMoney(p.market_value) + '</div>' +
        '</div>' +
      '</div>';
    }).join('');
  }

  // ---------------------------------------------------------------- 权益曲线
  function renderChart(points) {
    var canvas = $('equityChart');
    var dpr = window.devicePixelRatio || 1;
    var w = canvas.clientWidth || 320;
    var h = 160;
    canvas.width = w * dpr;
    canvas.height = h * dpr;
    var ctx = canvas.getContext('2d');
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    ctx.clearRect(0, 0, w, h);

    if (!points || points.length < 2) {
      ctx.fillStyle = '#8b9ab5';
      ctx.font = '12px sans-serif';
      ctx.textAlign = 'center';
      ctx.fillText('启动策略或下单后开始记录权益曲线', w / 2, h / 2);
      $('equityRange').textContent = '';
      return;
    }
    var vals = points.map(function (p) { return Number(p.equity); });
    var min = Math.min.apply(null, vals);
    var max = Math.max.apply(null, vals);
    var pad = (max - min) * 0.12 || Math.max(1, max * 0.001);
    min -= pad; max += pad;
    var padL = 8, padR = 8, padT = 12, padB = 16;
    var plotW = w - padL - padR, plotH = h - padT - padB;
    var x = function (i) { return padL + (plotW * i) / (points.length - 1); };
    var y = function (v) { return padT + plotH * (1 - (v - min) / (max - min)); };

    // 网格与极值标签
    ctx.strokeStyle = 'rgba(139,154,181,.18)';
    ctx.lineWidth = 1;
    [0, 0.5, 1].forEach(function (t) {
      var yy = padT + plotH * t;
      ctx.beginPath(); ctx.moveTo(padL, yy); ctx.lineTo(w - padR, yy); ctx.stroke();
    });
    ctx.fillStyle = '#8b9ab5';
    ctx.font = '10px sans-serif';
    ctx.textAlign = 'left';
    ctx.fillText(max.toFixed(0), padL + 2, padT + 9);
    ctx.textAlign = 'right';
    ctx.fillText(min.toFixed(0), w - padR - 2, padT + plotH - 2);

    var last = vals[vals.length - 1];
    var first = vals[0];
    var lineColor = last >= first ? '#ef4444' : '#22c55e';

    // 渐变填充
    var grad = ctx.createLinearGradient(0, padT, 0, padT + plotH);
    grad.addColorStop(0, last >= first ? 'rgba(239,68,68,.28)' : 'rgba(34,197,94,.28)');
    grad.addColorStop(1, 'rgba(59,130,246,0)');
    ctx.beginPath();
    ctx.moveTo(x(0), y(vals[0]));
    for (var i = 1; i < vals.length; i++) ctx.lineTo(x(i), y(vals[i]));
    ctx.lineTo(x(vals.length - 1), padT + plotH);
    ctx.lineTo(x(0), padT + plotH);
    ctx.closePath();
    ctx.fillStyle = grad;
    ctx.fill();

    // 折线
    ctx.beginPath();
    ctx.moveTo(x(0), y(vals[0]));
    for (var j = 1; j < vals.length; j++) ctx.lineTo(x(j), y(vals[j]));
    ctx.strokeStyle = lineColor;
    ctx.lineWidth = 1.8;
    ctx.lineJoin = 'round';
    ctx.stroke();

    // 末端点
    ctx.beginPath();
    ctx.arc(x(vals.length - 1), y(last), 3, 0, Math.PI * 2);
    ctx.fillStyle = lineColor;
    ctx.fill();

    var chg = first ? (last / first - 1) : 0;
    $('equityRange').textContent = points.length + ' 点 · ' + (chg >= 0 ? '+' : '') + (chg * 100).toFixed(2) + '%';
  }

  // ---------------------------------------------------------------- 快捷交易
  function submitTrade(side) {
    var symbol = $('tradeSymbol').value.trim();
    var qty = parseInt($('tradeQty').value, 10);
    var priceRaw = $('tradePrice').value.trim();
    var price = priceRaw === '' ? null : parseFloat(priceRaw);
    if (!symbol) { toast('请输入股票代码', true); return; }
    if (!qty || qty <= 0 || qty % 100 !== 0) { toast('数量必须为 100 的倍数', true); return; }
    if (price !== null && (!(price > 0))) { toast('价格无效', true); return; }

    var isLive = state.status && state.status.mode === 'live';
    var label = side === 'BUY' ? '买入' : '卖出';
    var body = '<div>标的：<b>' + esc(symbol.toUpperCase()) + '</b></div>' +
      '<div>方向：<b class="' + (side === 'BUY' ? 'side-buy' : 'side-sell') + '">' + label + '</b></div>' +
      '<div>数量：<b>' + qty + ' 股</b></div>' +
      '<div>价格：<b>' + (price !== null ? price.toFixed(2) : '市价') + '</b></div>' +
      (isLive ? '<div class="err">实盘委托将使用真实资金，请确认！</div>' : '');

    showModal('确认' + label, body, function () {
      api('/api/order', {
        method: 'POST',
        body: { symbol: symbol, side: side, qty: qty, price: price, confirm: true },
      }).then(function (data) {
        var o = data.order || {};
        toast(label + '委托已提交：' + (o.status || '') + (o.reason ? ' ' + o.reason : ''), o.status === 'REJECTED');
        refreshStatus();
      }).catch(function (e) { toast(e.message, true); });
    }, '确认' + label);
  }

  // ---------------------------------------------------------------- 委托与成交
  function refreshOrders() {
    return api('/api/orders').then(function (data) {
      var orders = data.orders || [];
      var box = $('orders');
      if (!orders.length) { box.innerHTML = '<div class="empty">暂无委托</div>'; return; }
      box.innerHTML = orders.map(function (o) {
        var pending = o.status === 'SUBMITTED' || o.status === 'PARTIAL';
        var sideCls = o.side === 'BUY' ? 'side-buy' : 'side-sell';
        var statusCls = o.status === 'FILLED' ? 'run' : (o.status === 'REJECTED' ? 'danger' : (pending ? 'warn' : ''));
        return '<div class="list-item">' +
          '<div class="item-main">' +
            '<div class="item-title"><span class="' + sideCls + '">' + (o.side === 'BUY' ? '买' : '卖') + '</span> ' +
              esc(o.symbol) + ' ' + o.qty + ' 股</div>' +
            '<div class="item-sub">' +
              (o.price !== null && o.price !== undefined ? '限价 ' + Number(o.price).toFixed(2) : '市价') +
              (o.avg_fill_price ? ' · 成交 ' + Number(o.avg_fill_price).toFixed(2) : '') +
              (o.fee ? ' · 费用 ' + Number(o.fee).toFixed(2) : '') +
              (o.reason ? '<br>' + esc(o.reason) : '') +
              '<br>' + esc((o.created_at || '').slice(0, 19)) +
            '</div>' +
          '</div>' +
          '<div class="item-right">' +
            '<span class="pill ' + statusCls + '">' + esc(o.status) + '</span>' +
            (pending ? '<div style="margin-top:6px"><button class="btn mini ghost" data-cancel="' + esc(o.order_id) + '">撤单</button></div>' : '') +
          '</div>' +
        '</div>';
      }).join('');
      Array.prototype.forEach.call(box.querySelectorAll('[data-cancel]'), function (btn) {
        btn.addEventListener('click', function () {
          var oid = btn.getAttribute('data-cancel');
          api('/api/order/cancel', { method: 'POST', body: { order_id: oid } }).then(function (r) {
            toast(r.ok ? '撤单已提交' : '撤单失败', !r.ok);
            refreshOrders(); refreshStatus();
          }).catch(function (e) { toast(e.message, true); });
        });
      });
    }).catch(function () {});
  }

  function refreshTrades() {
    return api('/api/trades').then(function (data) {
      var trades = data.trades || [];
      var box = $('trades');
      if (!trades.length) { box.innerHTML = '<div class="empty">暂无成交记录</div>'; return; }
      box.innerHTML = trades.map(function (t) {
        var sideCls = t.side === 'BUY' ? 'side-buy' : 'side-sell';
        var pnl = Number(t.realized_pnl || 0);
        return '<div class="list-item">' +
          '<div class="item-main">' +
            '<div class="item-title"><span class="' + sideCls + '">' + (t.side === 'BUY' ? '买' : '卖') + '</span> ' +
              esc(t.symbol) + ' ' + t.qty + ' 股 @ ' + Number(t.price).toFixed(2) + '</div>' +
            '<div class="item-sub">' + esc((t.dt || '').slice(0, 19)) +
              ' · 金额 ' + fmtMoney(t.amount) + ' · 费用 ' + Number(t.fee || 0).toFixed(2) +
              (t.reason ? '<br>' + esc(t.reason) : '') + '</div>' +
          '</div>' +
          '<div class="item-right">' +
            (t.side === 'SELL' ? '<div class="' + (pnl >= 0 ? 'up' : 'down') + '" style="font-weight:600">' + fmtMoney(pnl) + '</div>' : '') +
          '</div>' +
        '</div>';
      }).join('');
    }).catch(function () {});
  }

  // ---------------------------------------------------------------- 策略
  function loadConfig() {
    return api('/api/config').then(function (cfg) {
      state.config = cfg;
      var sel = $('stStrategy');
      sel.innerHTML = Object.keys(cfg.strategies || {}).map(function (name) {
        return '<option value="' + esc(name) + '">' + esc(name) + '</option>';
      }).join('');
      if (cfg.default_strategy) sel.value = cfg.default_strategy;
      $('stSymbols').value = (cfg.default_symbols || []).join(',');
      $('stInterval').value = cfg.interval || 5;
      applyStrategyParams();
      $('riskCfg').textContent = JSON.stringify(cfg.risk || {}, null, 2);
      var s = state.status || {};
      $('connInfo').innerHTML =
        '<div class="k">模式</div><div class="v">' + (cfg.mode === 'live' ? '实盘（QMT）' : '模拟盘（本地撮合）') + '</div>' +
        '<div class="k">行情源</div><div class="v">' + esc(cfg.source) + '</div>' +
        '<div class="k">轮询间隔</div><div class="v">' + esc(cfg.interval) + ' 秒</div>' +
        '<div class="k">服务器时间</div><div class="v">' + esc(s.server_time || '--') + '</div>' +
        '<div class="k">版本</div><div class="v">' + esc(s.version || '--') + '</div>';
      if (window.Android && typeof window.Android.showSetup === 'function') {
        $('switchServer').classList.remove('hidden');
      }
    }).catch(function (e) { toast(e.message, true); });
  }

  function applyStrategyParams() {
    if (!state.config) return;
    var name = $('stStrategy').value;
    var defaults = (state.config.strategies || {})[name] || {};
    $('stParams').value = JSON.stringify(defaults);
  }

  function startEngine() {
    var name = $('stStrategy').value;
    var symbols = $('stSymbols').value.split(',').map(function (s) { return s.trim(); }).filter(Boolean);
    var params;
    try {
      params = JSON.parse($('stParams').value || '{}');
    } catch (e) { toast('参数 JSON 格式错误', true); return; }
    var interval = parseFloat($('stInterval').value) || undefined;
    if (!symbols.length) { toast('请填写至少一个标的', true); return; }

    var isLive = state.status && state.status.mode === 'live';
    var body = '<div>策略：<b>' + esc(name) + '</b></div>' +
      '<div>标的：<b>' + esc(symbols.join(', ')) + '</b></div>' +
      '<div>参数：<code>' + esc(JSON.stringify(params)) + '</code></div>' +
      (isLive ? '<div class="err">实盘模式：策略将自动使用真实资金下单！</div>' : '');
    showModal('启动策略', body, function () {
      api('/api/strategy/start', {
        method: 'POST',
        body: { strategy: name, symbols: symbols, params: params, interval: interval },
      }).then(function () {
        toast('策略已启动');
        $('stMsg').textContent = '已启动 ' + name;
        refreshStatus();
      }).catch(function (e) {
        $('stMsg').textContent = e.message;
        toast(e.message, true);
      });
    }, '确认启动');
  }

  function stopEngine() {
    api('/api/strategy/stop', { method: 'POST', body: {} }).then(function (r) {
      toast(r.stopped ? '策略已停止' : '策略未在运行');
      refreshStatus();
    }).catch(function (e) { toast(e.message, true); });
  }

  // ---------------------------------------------------------------- 日志
  function refreshLogs(silent) {
    return api('/api/logs?lines=200').then(function (data) {
      var lines = data.lines || [];
      var box = $('logs');
      var atBottom = box.scrollTop + box.clientHeight >= box.scrollHeight - 30;
      box.textContent = lines.length ? lines.join('\n') : '暂无日志';
      if (atBottom || !silent) box.scrollTop = box.scrollHeight;
    }).catch(function () {});
  }

  // ---------------------------------------------------------------- 紧急停止
  function toggleKillSwitch() {
    var s = state.status || {};
    var active = !!(s.risk && s.risk.kill_switch);
    if (!active) {
      showModal('开启紧急停止', '<div>将立即禁止一切新委托并停止策略引擎。</div><div class="err">确认开启？</div>', function () {
        api('/api/kill-switch', { method: 'POST', body: { active: true } }).then(function () {
          toast('紧急停止已开启');
          refreshStatus();
        }).catch(function (e) { toast(e.message, true); });
      }, '开启');
    } else {
      showModal('解除紧急停止', '<div>解除后策略与手动下单将恢复可用。</div>', function () {
        api('/api/kill-switch', { method: 'POST', body: { active: false } }).then(function () {
          toast('紧急停止已解除');
          refreshStatus();
        }).catch(function (e) { toast(e.message, true); });
      }, '解除');
    }
  }

  // ---------------------------------------------------------------- 导航
  function switchTab(tab) {
    state.activeTab = tab;
    Array.prototype.forEach.call(document.querySelectorAll('.tab'), function (el) {
      el.classList.toggle('active', el.id === 'tab-' + tab);
    });
    Array.prototype.forEach.call(document.querySelectorAll('.bottom-nav button'), function (btn) {
      btn.classList.toggle('active', btn.getAttribute('data-tab') === tab);
    });
    if (tab === 'orders') { refreshOrders(); refreshTrades(); }
    if (tab === 'logs') refreshLogs(false);
    if (tab === 'settings') loadConfig();
  }

  // ---------------------------------------------------------------- 事件绑定
  function bind() {
    $('loginBtn').addEventListener('click', doLogin);
    $('loginToken').addEventListener('keydown', function (e) { if (e.key === 'Enter') doLogin(); });

    Array.prototype.forEach.call(document.querySelectorAll('.bottom-nav button'), function (btn) {
      btn.addEventListener('click', function () { switchTab(btn.getAttribute('data-tab')); });
    });

    $('buyBtn').addEventListener('click', function () { submitTrade('BUY'); });
    $('sellBtn').addEventListener('click', function () { submitTrade('SELL'); });
    $('killBtn').addEventListener('click', toggleKillSwitch);

    $('stStrategy').addEventListener('change', applyStrategyParams);
    $('startBtn').addEventListener('click', startEngine);
    $('stopBtn').addEventListener('click', stopEngine);
    $('logRefresh').addEventListener('click', function () { refreshLogs(false); });

    $('modalCancel').addEventListener('click', hideModal);
    $('modalOk').addEventListener('click', function () {
      var fn = state.modalOk;
      hideModal();
      if (fn) fn();
    });
    $('modal').addEventListener('click', function (e) { if (e.target === $('modal')) hideModal(); });

    $('logoutBtn').addEventListener('click', function () {
      localStorage.removeItem(TOKEN_KEY);
      state.token = '';
      showLogin('');
    });
    $('switchServer').addEventListener('click', function () {
      if (window.Android && typeof window.Android.showSetup === 'function') window.Android.showSetup();
    });
  }

  // ---------------------------------------------------------------- 启动
  function init() {
    bind();
    // 支持 APK / 浏览器通过 ?token=xxx 首次免输入
    var m = location.search.match(/[?&]token=([^&]+)/);
    if (m) {
      state.token = decodeURIComponent(m[1]);
      localStorage.setItem(TOKEN_KEY, state.token);
      if (window.history && history.replaceState) history.replaceState(null, '', location.pathname);
    }
    if (!state.token) {
      showLogin('');
      return;
    }
    api('/api/status').then(function (data) {
      state.status = data;
      enterApp();
    }).catch(function () {
      showLogin('');
    });
  }

  document.addEventListener('DOMContentLoaded', init);
})();
