"""Preview origin for the cloudflared tunnel: dist/ on 4001, no-store so
the edge never caches a stylesheet between rebuilds."""
import sys
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer


class Handler(SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()

    def log_message(self, *_):
        pass


if __name__ == "__main__":
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 4001
    ThreadingHTTPServer(("", port), partial(Handler, directory="dist")).serve_forever()
