"""A small web app that uses only Python's standard library."""

import json
import os
import signal
import socket
import sys
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

GREETING = os.environ.get("GREETING", "Hello")


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            self.reply(200, {"status": "ok"})
        elif self.path == "/":
            self.reply(200, {"message": f"{GREETING} from {socket.gethostname()}"})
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
        # One line per request on standard output, where docker logs finds
        # it. The health checks are left out, so they do not fill the log.
        if self.path != "/health":
            print(f"{self.command} {self.path} {args[1]}")


def stop(signum, frame):
    # docker stop sends SIGTERM. As process 1, Python would ignore it and be
    # killed after ten seconds, so it must be handled here (lesson 100).
    print("stopping")
    sys.exit(0)


signal.signal(signal.SIGTERM, stop)
server = ThreadingHTTPServer(("0.0.0.0", 8000), Handler)
print("listening on port 8000")
server.serve_forever()
