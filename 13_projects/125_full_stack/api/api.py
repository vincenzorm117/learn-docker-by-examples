"""A small API that counts visits, keeping the count in a file."""

import json
import os
import pathlib
import signal
import socket
import sys
import threading
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

DATA_FILE = pathlib.Path(os.environ.get("DATA_FILE", "/data/visits.txt"))
lock = threading.Lock()


def add_visit():
    with lock:
        visits = int(DATA_FILE.read_text()) if DATA_FILE.exists() else 0
        visits += 1
        DATA_FILE.write_text(str(visits))
        return visits


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            self.reply(200, {"status": "ok"})
        elif self.path == "/api/visits":
            self.reply(200, {"visits": add_visit(), "served_by": socket.gethostname()})
        else:
            self.reply(404, {"error": f"no page at {self.path}"})

    def reply(self, status, body):
        data = json.dumps(body).encode() + b"\n"
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def log_message(self, format, *args):
        if self.path != "/health":
            print(f"{self.command} {self.path} {args[1]}")


signal.signal(signal.SIGTERM, lambda signum, frame: sys.exit(0))
server = ThreadingHTTPServer(("0.0.0.0", 8000), Handler)
print("api listening on port 8000")
server.serve_forever()
