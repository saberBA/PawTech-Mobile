#!/usr/bin/env python3
"""
Real-time MJPEG Stream Server
"""
import cv2
import threading
import socket
import http.server
import socketserver
from socketserver import ThreadingMixIn
import numpy as np
import time

RTSP_URL = "rtsp://192.168.1.156:554/stream"
PORT = 8090

frame_buffer = None
frame_lock = threading.Lock()

def read_camera():
    global frame_buffer
    cap = cv2.VideoCapture(RTSP_URL)
    cap.set(cv2.CAP_PROP_BUFFERSIZE, 1)
    
    while True:
        ret, frame = cap.read()
        if ret and frame is not None:
            with frame_lock:
                frame_buffer = frame.copy()
        time.sleep(0.03)

class MJPEGHandler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/' or self.path == '/index.html':
            self.send_response(200)
            self.send_header('Content-Type', 'text/html')
            self.end_headers()
            self.wfile.write(b'''<!DOCTYPE html>
<html>
<head>
    <title>PawTech Live Stream</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body { margin: 0; background: #000; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        img { max-width: 100%; max-height: 100vh; }
    </style>
</head>
<body>
    <img src="/stream.jpg" />
</body>
</html>''')
        elif self.path == '/stream.jpg' or self.path == '/mjpeg':
            self.send_response(200)
            self.send_header('Content-Type', 'multipart/x-mixed-replace; boundary=frame')
            self.end_headers()
            
            while True:
                with frame_lock:
                    if frame_buffer is None:
                        continue
                    _, jpg = cv2.imencode('.jpg', frame_buffer, [cv2.IMWRITE_JPEG_QUALITY, 80])
                
                try:
                    self.wfile.write(b'--frame\r\n')
                    self.wfile.write(b'Content-Type: image/jpeg\r\n')
                    self.wfile.write(f'Content-Length: {len(jpg)}\r\n\r\n'.encode())
                    self.wfile.write(jpg.tobytes())
                    self.wfile.write(b'\r\n')
                except:
                    break
        elif self.path == '/health':
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            with frame_lock:
                status = "streaming" if frame_buffer is not None else "no frame"
            self.wfile.write(f'{{"status": "{status}"}}'.encode())
        else:
            self.send_response(404)
            self.end_headers()

class ThreadingHTTPServer(ThreadingMixIn, socketserver.TCPServer):
    allow_reuse_address = True

print(f"Starting real-time MJPEG stream on http://localhost:{PORT}")
print(f"Open http://localhost:{PORT} in your browser")

threading.Thread(target=read_camera, daemon=True).start()

with ThreadingHTTPServer(("", PORT), MJPEGHandler) as httpd:
    httpd.serve_forever()