#!/usr/bin/env python3
"""
HTTP server for HLS stream with proper CORS headers
"""
import http.server
import socketserver
from socketserver import ThreadingMixIn
import os

PORT = 8090
HLS_DIR = "/Users/saber/Desktop/pawtech-mobile/pawtech-5w1tfs/python_knn/hls_streams"

HTML = """<!DOCTYPE html>
<html>
<head>
    <title>PawTech Camera Stream</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <script src="https://cdn.jsdelivr.net/npm/hls.js@latest"></script>
    <style>
        body { margin: 0; background: #000; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        video { max-width: 100%; max-height: 100vh; }
    </style>
</head>
<body>
    <video id="video" controls></video>
    <script>
        var video = document.getElementById('video');
        var hls = new Hls();
        hls.loadSource('/stream.m3u8');
        hls.attachMedia(video);
        hls.on(Hls.Events.MANIFEST_PARSED, function() { video.play(); });
    </script>
</body>
</html>"""

class HLSHandler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=HLS_DIR, **kwargs)
    
    def do_GET(self):
        if self.path == '/' or self.path == '/index.html':
            self.send_response(200)
            self.send_header('Content-Type', 'text/html')
            self.end_headers()
            self.wfile.write(HTML.encode())
        else:
            super().do_GET()
    
    def end_headers(self):
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', '*')
        self.send_header('Cache-Control', 'no-cache, no-store, must-revalidate')
        self.send_header('Expires', '0')
        if self.path.endswith('.m3u8'):
            self.send_header('Content-Type', 'application/vnd.apple.mpegurl')
        elif self.path.endswith('.ts'):
            self.send_header('Content-Type', 'video/mp2t')
        super().end_headers()

class ThreadingHTTPServer(ThreadingMixIn, socketserver.TCPServer):
    allow_reuse_address = True

print(f"Serving HLS stream on http://localhost:{PORT}")
print(f"Open http://localhost:{PORT} in your browser")

with ThreadingHTTPServer(("", PORT), HLSHandler) as httpd:
    httpd.serve_forever()