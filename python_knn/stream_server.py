#!/usr/bin/env python3
"""
RTSP to HLS Streaming Server - Using FFmpeg for HLS output
"""

import subprocess
import threading
import logging
import os
import http.server
from socketserver import ThreadingMixIn

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

RTSP_URL = "rtsp://192.168.1.156:554/stream"
SERVER_PORT = 8090

HLS_DIR = "/tmp/pawtech_hls"
HLS_PLAYLIST = f"{HLS_DIR}/stream.m3u8"
FFMPEG_PROCESS = None

os.makedirs(HLS_DIR, exist_ok=True)

HTML_PAGE = """<!DOCTYPE html>
<html>
<head>
    <title>PawTech Camera Stream</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body { margin: 0; background: #000; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        img { max-width: 100%; max-height: 100vh; }
    </style>
</head>
<body>
    <img src="/stream.mjpeg" />
</body>
</html>"""

class HLSRequestHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', 'Content-Type')
        self.send_header('Cache-Control', 'no-cache, no-store, must-revalidate')
        super().end_headers()

    def do_OPTIONS(self):
        self.send_response(200)
        self.end_headers()

    def do_GET(self):
        if self.path == '/' or self.path == '/index.html':
            self.send_response(200)
            self.send_header('Content-Type', 'text/html')
            self.end_headers()
            self.wfile.write(HTML_PAGE.encode())
        elif self.path == '/stream.m3u8':
            if os.path.exists(HLS_PLAYLIST):
                self.send_response(200)
                self.send_header('Content-Type', 'application/vnd.apple.mpegurl')
                self.send_header('Content-Length', os.path.getsize(HLS_PLAYLIST))
                self.end_headers()
                with open(HLS_PLAYLIST, 'rb') as f:
                    self.wfile.write(f.read())
            else:
                self.send_response(404)
                self.send_header('Content-Type', 'text/plain')
                self.end_headers()
                self.wfile.write(b'HLS stream not ready')
        elif self.path.startswith('/stream'):
            self.path = HLS_DIR + self.path
            super().do_GET()
        else:
            super().do_GET()

    def log_message(self, format, *args):
        logger.info(f"{self.client_address[0]} - {format % args}")

class ThreadingHTTPServer(ThreadingMixIn, http.server.HTTPServer):
    allow_reuse_address = True
    daemon_threads = True

def start_ffmpeg():
    global FFMPEG_PROCESS
    cmd = [
        'ffmpeg',
        '-rtsp_transport', 'tcp',
        '-i', RTSP_URL,
        '-c:v', 'libx264',
        '-preset', 'ultrafast',
        '-tune', 'zerolatency',
        '-b:v', '1000k',
        '-maxrate', '1500k',
        '-bufsize', '2000k',
        '-g', '30',
        '-hls_time', '1',
        '-hls_list_size', '3',
        '-hls_flags', 'delete_segments+append_list+omit_endlist',
        '-sc_threshold', '0',
        '-f', 'hls',
        HLS_PLAYLIST
    ]

    logger.info(f"Starting FFmpeg with command: {' '.join(cmd)}")

    while True:
        FFMPEG_PROCESS = subprocess.Popen(cmd, stderr=subprocess.PIPE, stdout=subprocess.PIPE)
        return_code = FFMPEG_PROCESS.wait()

        if return_code != 0:
            logger.warning(f"FFmpeg exited with code {return_code}, restarting in 3 seconds...")
            stderr = FFMPEG_PROCESS.stderr.read().decode('utf-8', errors='ignore')
            logger.warning(f"FFmpeg error: {stderr[-500:]}")
            import time
            time.sleep(3)
        else:
            break

def main():
    threading.Thread(target=start_ffmpeg, daemon=True).start()

    import time
    time.sleep(2)

    server = ThreadingHTTPServer(('', SERVER_PORT), HLSRequestHandler)
    logger.info(f"HLS Server running on http://0.0.0.0:{SERVER_PORT}")
    logger.info(f"Stream URL: http://YOUR_IP:{SERVER_PORT}/stream.m3u8")
    logger.info(f"Open http://YOUR_IP:{SERVER_PORT} in browser to test")

    try:
        server.serve_forever()
    except KeyboardInterrupt:
        logger.info("Server stopped")
        if FFMPEG_PROCESS:
            FFMPEG_PROCESS.terminate()

if __name__ == "__main__":
    main()