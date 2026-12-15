import hashlib
import json
import os
import sys
from datetime import datetime, timezone, timedelta
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import urlparse

PORT = int(os.environ.get("PORT", "8080"))
BASE_DIR = os.path.dirname(os.path.abspath(__file__))

WATCHED_FILES = [
    "data/pontos_balneabilidade.geojson",
    "data/areas_risco_tubarao.geojson",
    "data/clima_recife.geojson",
    "data/tabua_mares.geojson",
    "data/balneabilidade_historico.js",
]


def get_live_state():
    """Return current server time and a version hash of monitored data files."""
    recife_tz = timezone(timedelta(hours=-3))
    now = datetime.now(recife_tz)
    hasher = hashlib.md5()
    file_mtimes = {}

    for rel_path in WATCHED_FILES:
        full_path = os.path.join(BASE_DIR, rel_path.replace("/", os.sep))
        if os.path.exists(full_path):
            mtime = os.path.getmtime(full_path)
            file_mtimes[rel_path] = mtime
            hasher.update(f"{rel_path}:{mtime}".encode("utf-8"))

    return {
        "status": "online",
        "server_time_iso": now.isoformat(),
        "server_time_br": now.strftime("%d/%m/%Y %H:%M:%S"),
        "data_version": hasher.hexdigest()[:12],
        "files": file_mtimes,
    }


class RealtimePortalHandler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=BASE_DIR, **kwargs)

    def end_headers(self):
        # Prevent browser and proxy caching so public viewers always get real-time updates
        self.send_header("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0")
        self.send_header("Pragma", "no-cache")
        self.send_header("Expires", "0")
        self.send_header("Access-Control-Allow-Origin", "*")
        super().end_headers()

    def do_GET(self):
        parsed = urlparse(self.path)
        if parsed.path == "/api/live-state":
            payload = json.dumps(get_live_state(), ensure_ascii=False).encode("utf-8")
            self.send_response(200)
            self.send_header("Content-Type", "application/json; charset=utf-8")
            self.send_header("Content-Length", str(len(payload)))
            self.end_headers()
            self.wfile.write(payload)
            return

        if parsed.path == "/health":
            payload = b'{"ok":true}'
            self.send_response(200)
            self.send_header("Content-Type", "application/json; charset=utf-8")
            self.send_header("Content-Length", str(len(payload)))
            self.end_headers()
            self.wfile.write(payload)
            return

        if parsed.path in ("/dashboard", "/dashboard/"):
            self.send_response(302)
            self.send_header("Location", "/balneabilidade.html")
            self.end_headers()
            return

        super().do_GET()

    def log_message(self, format, *args):
        # Concise request logging
        sys.stdout.write(f"[{datetime.now().strftime('%H:%M:%S')}] {self.address_string()} - {format % args}\n")
        sys.stdout.flush()


if __name__ == "__main__":
    ThreadingHTTPServer.allow_reuse_address = True
    server = ThreadingHTTPServer(("0.0.0.0", PORT), RealtimePortalHandler)
    print(f"Geoportal Realtime Server running on http://0.0.0.0:{PORT}")
    sys.stdout.flush()
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nServer stopped.")
        server.server_close()
