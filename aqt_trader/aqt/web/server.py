"""基于标准库的 HTTP 服务：提供手机 Web 控制台静态页面与 JSON API。"""
from __future__ import annotations

import hmac
import json
import logging
import mimetypes
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs, urlparse

from .service import TradingService

log = logging.getLogger("aqt.web")

STATIC_FILES = {
    "/": "index.html",
    "/index.html": "index.html",
    "/app.js": "app.js",
    "/style.css": "style.css",
    "/manifest.webmanifest": "manifest.webmanifest",
}


class _Handler(BaseHTTPRequestHandler):
    svc: TradingService = None  # type: ignore[assignment]
    server_version = "aqt-web/0.1"
    protocol_version = "HTTP/1.1"

    def log_message(self, fmt, *args):  # 避免刷屏，降级到 debug
        log.debug("%s %s", self.address_string(), fmt % args)

    # ------------------------------------------------------------------ 响应
    def _send(self, code: int, body: bytes, content_type: str) -> None:
        self.send_response(code)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    def _json(self, code: int, obj: dict) -> None:
        self._send(code, json.dumps(obj, ensure_ascii=False).encode("utf-8"), "application/json; charset=utf-8")

    # ------------------------------------------------------------------ 鉴权
    def _authorized(self) -> bool:
        token = self.headers.get("X-Auth-Token", "")
        if not token:
            qs = parse_qs(urlparse(self.path).query)
            token = (qs.get("token") or [""])[0]
        return bool(self.svc.token) and hmac.compare_digest(token, self.svc.token)

    def _read_json(self) -> dict:
        try:
            length = int(self.headers.get("Content-Length", "0") or 0)
        except ValueError:
            length = 0
        if length <= 0:
            return {}
        if length > 1_000_000:
            raise ValueError("请求体过大")
        raw = self.rfile.read(length)
        try:
            data = json.loads(raw.decode("utf-8"))
        except Exception as e:
            raise ValueError("JSON 解析失败") from e
        if not isinstance(data, dict):
            raise ValueError("请求体必须为 JSON 对象")
        return data

    # ------------------------------------------------------------------ GET
    def do_GET(self) -> None:
        parsed = urlparse(self.path)
        path = parsed.path
        if path in STATIC_FILES:
            f = self.svc.static_dir / STATIC_FILES[path]
            if not f.exists():
                self._json(404, {"error": "静态资源缺失"})
                return
            ctype = mimetypes.guess_type(f.name)[0] or "application/octet-stream"
            if f.suffix == ".webmanifest":
                ctype = "application/manifest+json"
            elif ctype.startswith("text/") or ctype in ("application/javascript",):
                ctype += "; charset=utf-8"
            self._send(200, f.read_bytes(), ctype)
            return

        if not path.startswith("/api/"):
            self._json(404, {"error": "not found"})
            return
        if not self._authorized():
            self._json(401, {"error": "未授权：token 无效"})
            return
        try:
            if path == "/api/status":
                self._json(200, self.svc.get_status())
            elif path == "/api/orders":
                self._json(200, {"orders": self.svc.get_orders()})
            elif path == "/api/trades":
                self._json(200, {"trades": self.svc.get_trades()})
            elif path == "/api/logs":
                qs = parse_qs(parsed.query)
                try:
                    n = int((qs.get("lines") or ["200"])[0])
                except ValueError:
                    n = 200
                n = max(1, min(500, n))
                self._json(200, {"lines": self.svc.get_logs(n)})
            elif path == "/api/config":
                self._json(200, self.svc.get_config_public())
            else:
                self._json(404, {"error": "未知接口"})
        except ValueError as e:
            self._json(400, {"error": str(e)})
        except Exception as e:
            log.exception("GET %s 异常", path)
            self._json(500, {"error": str(e)})

    def do_HEAD(self) -> None:
        self.do_GET()

    # ------------------------------------------------------------------ POST
    def do_POST(self) -> None:
        path = urlparse(self.path).path
        if not path.startswith("/api/"):
            self._json(404, {"error": "not found"})
            return
        try:
            body = self._read_json()
        except ValueError as e:
            self._json(400, {"error": str(e)})
            return

        if path == "/api/login":
            token = str(body.get("token", ""))
            if self.svc.token and hmac.compare_digest(token, self.svc.token):
                self._json(200, {"ok": True, "mode": self.svc.mode})
            else:
                self._json(401, {"error": "token 错误"})
            return

        if not self._authorized():
            self._json(401, {"error": "未授权：token 无效"})
            return

        try:
            if path == "/api/strategy/start":
                info = self.svc.start_engine(
                    strategy_name=str(body.get("strategy") or ""),
                    params=body.get("params") or {},
                    symbols=body.get("symbols"),
                    interval=float(body["interval"]) if body.get("interval") else None,
                )
                self._json(200, {"ok": True, "engine": info})
            elif path == "/api/strategy/stop":
                stopped = self.svc.stop_engine()
                self._json(200, {"ok": True, "stopped": stopped})
            elif path == "/api/order":
                if not body.get("confirm"):
                    self._json(400, {"error": "缺少 confirm=true 确认"})
                    return
                if not all(k in body for k in ("symbol", "side", "qty")):
                    self._json(400, {"error": "缺少 symbol/side/qty"})
                    return
                order = self.svc.place_order(
                    str(body["symbol"]), str(body["side"]), int(body["qty"]),
                    body.get("price"), reason=str(body.get("reason") or "手机手动下单"),
                )
                self._json(200, {"ok": True, "order": order})
            elif path == "/api/order/cancel":
                ok = self.svc.cancel_order(str(body.get("order_id", "")))
                self._json(200, {"ok": ok})
            elif path == "/api/kill-switch":
                active = self.svc.set_kill_switch(bool(body.get("active")))
                self._json(200, {"ok": True, "kill_switch": active})
            else:
                self._json(404, {"error": "未知接口"})
        except ValueError as e:
            self._json(400, {"error": str(e)})
        except RuntimeError as e:
            self._json(409, {"error": str(e)})
        except Exception as e:
            log.exception("POST %s 异常", path)
            self._json(500, {"error": str(e)})


def make_server(service: TradingService, host: str = "0.0.0.0", port: int = 8765) -> ThreadingHTTPServer:
    class Handler(_Handler):
        svc = service

    class Server(ThreadingHTTPServer):
        daemon_threads = True
        allow_reuse_address = True

    return Server((host, port), Handler)
