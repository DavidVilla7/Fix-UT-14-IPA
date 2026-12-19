"""Experimental local FUT data model and loopback HTTP service.
Endpoints are provisional until mapped to the FIFA 14 iOS client.
"""
import json, pathlib, threading
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

class ClubStore:
    def __init__(self, path):
        self.path = pathlib.Path(path)
        self.lock = threading.RLock()
    def read(self):
        with self.lock:
            if self.path.exists():
                return json.loads(self.path.read_text())
            return {'version': 1, 'clubName': 'Local FC', 'coins': 200000000, 'items': [], 'squad': []}
    def update(self, changes):
        with self.lock:
            state = self.read()
            for key in ('clubName', 'coins', 'items', 'squad'):
                if key in changes:
                    state[key] = changes[key]
            self.path.parent.mkdir(parents=True, exist_ok=True)
            tmp = self.path.with_suffix('.tmp')
            tmp.write_text(json.dumps(state), encoding='utf-8')
            tmp.replace(self.path)
            return state

def serve(store, port=18714):
    class Handler(BaseHTTPRequestHandler):
        def reply(self, status, value):
            data = json.dumps(value).encode()
            self.send_response(status)
            self.send_header('Content-Type', 'application/json')
            self.send_header('Content-Length', str(len(data)))
            self.end_headers()
            self.wfile.write(data)
        def do_GET(self):
            if self.path == '/local/club':
                self.reply(200, store.read())
            else:
                self.reply(404, {'error': 'unknown endpoint'})
        def do_POST(self):
            if self.path != '/local/club':
                return self.reply(404, {'error': 'unknown endpoint'})
            try:
                size = int(self.headers.get('Content-Length', '0'))
                if not 0 < size <= 1048576:
                    raise ValueError('invalid length')
                changes = json.loads(self.rfile.read(size))
                if not isinstance(changes, dict):
                    raise ValueError('expected object')
                self.reply(200, store.update(changes))
            except (ValueError, OSError) as exc:
                self.reply(400, {'error': str(exc)})
    ThreadingHTTPServer(('127.0.0.1', port), Handler).serve_forever()

if __name__ == '__main__':
    serve(ClubStore(pathlib.Path.home() / '.fifa14-local' / 'club.json'))

