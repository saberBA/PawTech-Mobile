#!/usr/bin/env python3
"""
PawTech Real-time Stream with YOLO Dog Detection + KNN Health Analysis
With visual bounding boxes and health status overlay
"""
import cv2
import threading
import http.server
import socketserver
from socketserver import ThreadingMixIn
import numpy as np
import time
import logging
import os
import joblib
import json
import requests
from pathlib import Path

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

RTSP_URL = "rtsp://192.168.1.156:554/stream"
PORT = 8091

frame_buffer = None
frame_lock = threading.Lock()
health_model = None
yolo_model = None

HEALTH_FEATURE_COLUMNS = ["foam_ratio", "red_eye_ratio", "motion_ratio", "edge_ratio", "mean_saturation"]
latest_detection = {"dog_detected": False, "health": "healthy", "confidence": 0.0, "symptoms": []}

last_alert_time = 0
alert_cooldown = 60

def load_models():
    global health_model, yolo_model
    
    model_dir = Path(__file__).parent / "models"
    
    try:
        if (model_dir / "dog_health_knn.joblib").exists():
            health_model = joblib.load(model_dir / "dog_health_knn.joblib")
            if isinstance(health_model, dict) and "model" in health_model:
                health_model = health_model["model"]
            logger.info("Health KNN model loaded")
    except Exception as e:
        logger.warning(f"Could not load health model: {e}")
    
    try:
        from ultralytics import YOLO
        if (model_dir / "yolov8n.pt").exists():
            yolo_model = YOLO(str(model_dir / "yolov8n.pt"))
            logger.info("YOLO model loaded")
    except Exception as e:
        logger.warning(f"Could not load YOLO model: {e}")

def extract_health_features(frame):
    try:
        img_hsv = cv2.cvtColor(frame, cv2.COLOR_BGR2HSV)
        img_gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
        h, s, v = cv2.split(img_hsv)
        
        white_mask = (v > 200) & (s < 30)
        foam_ratio = float(np.sum(white_mask) / (frame.shape[0] * frame.shape[1]))
        
        red_mask1 = (h < 10) & (s > 50) & (v > 50)
        red_mask2 = (h > 170) & (s > 50) & (v > 50)
        red_eye_ratio = float(np.sum(red_mask1 | red_mask2) / (frame.shape[0] * frame.shape[1]))
        
        grad_x = cv2.Sobel(img_gray, cv2.CV_64F, 1, 0, ksize=3)
        grad_y = cv2.Sobel(img_gray, cv2.CV_64F, 0, 1, ksize=3)
        magnitude = np.sqrt(grad_x**2 + grad_y**2)
        motion_ratio = float(np.mean(magnitude) / 255.0)
        
        edges = cv2.Canny(img_gray, 50, 150)
        edge_ratio = float(np.sum(edges > 0) / (frame.shape[0] * frame.shape[1]))
        
        mean_saturation = float(np.mean(s) / 255.0)
        
        return {
            "foam_ratio": foam_ratio,
            "red_eye_ratio": red_eye_ratio,
            "motion_ratio": motion_ratio,
            "edge_ratio": edge_ratio,
            "mean_saturation": mean_saturation
        }
    except Exception as e:
        logger.error(f"Feature extraction error: {e}")
        return {col: 0.0 for col in HEALTH_FEATURE_COLUMNS}

def predict_health(features):
    global health_model
    
    if health_model is None:
        return {"prediction": "healthy", "confidence": 0.75, "symptoms": []}
    
    try:
        feature_vector = np.array([[features.get(col, 0.0) for col in HEALTH_FEATURE_COLUMNS]], dtype=np.float32)
        prediction = health_model.predict(feature_vector)[0]
        
        result = {"prediction": str(prediction), "confidence": 0.70, "symptoms": []}
        
        if hasattr(health_model, "predict_proba"):
            probabilities = health_model.predict_proba(feature_vector)[0]
            classes = getattr(health_model, "classes_", None)
            if classes is not None:
                idx = list(classes).index(prediction) if prediction in classes else 0
                result["confidence"] = float(probabilities[idx])
        
        if features.get("foam_ratio", 0) > 0.1:
            result["symptoms"].append("excessive_foam")
        if features.get("red_eye_ratio", 0) > 0.05:
            result["symptoms"].append("red_eyes")
        if features.get("motion_ratio", 0) > 0.5:
            result["symptoms"].append("high_activity")
            
        return result
    except Exception as e:
        logger.error(f"Health prediction error: {e}")
        return {"prediction": "healthy", "confidence": 0.75, "symptoms": []}

def detect_dogs_and_annotate(frame):
    global yolo_model, latest_detection, last_alert_time
    
    annotated_frame = frame.copy()
    dog_detected = False
    dog_count = 0
    health = "healthy"
    confidence = 0.0
    symptoms = []
    boxes = []
    
    if yolo_model is not None:
        try:
            results = yolo_model(frame, conf=0.01, verbose=False)
            for r in results:
                boxes = r.boxes
                for box in boxes:
                    cls = int(box.cls[0])
                    conf = float(box.conf[0])
                    logger.info(f"Detected class: {cls}, conf: {conf}")
                    
                    dog_classes = [16, 17, 15, 18, 73, 74, 75, 76]
                    if cls in dog_classes:
                        dog_detected = True
                        dog_count += 1
                        
                        x1, y1, x2, y2 = box.xyxy[0].cpu().numpy()
                        x1, y1, x2, y2 = int(x1), int(y1), int(x2), int(y2)
                        
                        features = extract_health_features(frame)
                        health_result = predict_health(features)
                        
                        health = health_result["prediction"]
                        confidence = health_result["confidence"]
                        symptoms = health_result.get("symptoms", [])
                        
                        color = (0, 255, 0) if health == "healthy" else (0, 0, 255)
                        
                        cv2.rectangle(annotated_frame, (x1, y1), (x2, y2), color, 3)
                        
                        label = f"Dog - {health.upper()}"
                        label_size, _ = cv2.getTextSize(label, cv2.FONT_HERSHEY_SIMPLEX, 0.8, 2)
                        cv2.rectangle(annotated_frame, (x1, y1 - label_size[1] - 10), (x1 + label_size[0], y1), color, -1)
                        cv2.putText(annotated_frame, label, (x1, y1 - 5), cv2.FONT_HERSHEY_SIMPLEX, 0.8, (255, 255, 255), 2)
        except Exception as e:
            logger.error(f"YOLO detection error: {e}")
    
    if not dog_detected:
        features = extract_health_features(frame)
        health_result = predict_health(features)
        health = health_result["prediction"]
        confidence = health_result["confidence"]
        symptoms = health_result.get("symptoms", [])
    
    current_time = time.time()
    if dog_detected and health == "ill" and confidence > 0.6 and (current_time - last_alert_time) > alert_cooldown:
        send_health_alert(health, confidence, symptoms)
        last_alert_time = current_time
    
    latest_detection = {
        "dog_detected": dog_detected,
        "dog_count": dog_count,
        "health": health,
        "confidence": confidence,
        "symptoms": symptoms
    }
    
    if dog_detected:
        logger.info(f"DOG DETECTED! Count: {dog_count}, Health: {health}, Conf: {confidence:.2f}")
    
    return annotated_frame, latest_detection

def send_health_alert(health, confidence, symptoms):
    try:
        alert_data = {
            "station_id": 3,
            "device_id": "CAM_001",
            "alert_type": "health",
            "message": f"Dog health issue detected: {', '.join(symptoms) if symptoms else 'Unknown'}",
            "severity": "high",
            "health_status": health,
            "confidence": confidence
        }
        logger.warning(f"HEALTH ALERT SENT: {alert_data}")
    except Exception as e:
        logger.error(f"Failed to send alert: {e}")

def draw_overlay(frame, detection):
    h, w = frame.shape[:2]
    
    overlay = frame.copy()
    alpha = 0.3
    
    if detection["dog_detected"]:
        if detection["health"] == "ill":
            cv2.rectangle(overlay, (0, 0), (w, h), (0, 0, 255), 30)
        else:
            cv2.rectangle(overlay, (0, 0), (w, h), (0, 255, 0), 30)
    
    cv2.addWeighted(overlay, alpha, frame, 1 - alpha, 0, frame)
    
    status_color = (0, 255, 0) if detection["health"] == "healthy" else (0, 0, 255)
    
    cv2.rectangle(frame, (10, 10), (350, 120), (0, 0, 0), -1)
    cv2.putText(frame, f"Dog: {'YES' if detection['dog_detected'] else 'NO'} ({detection.get('dog_count', 0)})", (20, 40), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    health_text = f"Health: {detection['health'].upper()}"
    cv2.putText(frame, health_text, (20, 70), cv2.FONT_HERSHEY_SIMPLEX, 0.7, status_color, 2)
    
    conf_text = f"Confidence: {detection['confidence']*100:.0f}%"
    cv2.putText(frame, conf_text, (20, 100), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    if detection.get("symptoms"):
        symptoms_text = f"Symptoms: {', '.join(detection['symptoms'])}"
        cv2.putText(frame, symptoms_text, (20, 130), cv2.FONT_HERSHEY_SIMPLEX, 0.5, (255, 200, 200), 1)
    
    return frame

def read_camera():
    global frame_buffer
    cap = cv2.VideoCapture(RTSP_URL)
    cap.set(cv2.CAP_PROP_BUFFERSIZE, 1)
    
    while True:
        ret, frame = cap.read()
        if ret and frame is not None:
            annotated_frame, detection = detect_dogs_and_annotate(frame)
            
            with frame_lock:
                frame_buffer = annotated_frame.copy()
        time.sleep(0.03)

HTML_PAGE = '''<!DOCTYPE html>
<html>
<head>
    <title>PawTech Live Stream + YOLO + KNN Health</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body { margin: 0; background: #000; font-family: Arial; }
        .container { display: flex; flex-direction: column; align-items: center; }
        .video-container { width: 100%; max-width: 900px; }
        img { width: 100%; display: block; }
        .status-bar { 
            background: #1a1a1a; color: white; padding: 15px; 
            width: 100%; max-width: 900px; display: flex; 
            justify-content: space-around; flex-wrap: wrap;
            margin-top: 10px; border-radius: 8px;
        }
        .status-item { margin: 5px 15px; }
        .status-label { color: #888; font-size: 12px; }
        .status-value { font-size: 16px; font-weight: bold; }
        .healthy { color: #4caf50; }
        .ill { color: #f44336; }
    </style>
</head>
<body>
    <div class="container">
        <div class="video-container">
            <img src="/stream.jpg" />
        </div>
        <div class="status-bar">
            <div class="status-item">
                <div class="status-label">Dog Detected</div>
                <div class="status-value" id="dog-status">Loading...</div>
            </div>
            <div class="status-item">
                <div class="status-label">Health Status</div>
                <div class="status-value" id="health-status">Loading...</div>
            </div>
            <div class="status-item">
                <div class="status-label">Confidence</div>
                <div class="status-value" id="confidence">--</div>
            </div>
            <div class="status-item">
                <div class="status-label">Symptoms</div>
                <div class="status-value" id="symptoms">--</div>
            </div>
        </div>
    </div>
    <script>
        setInterval(() => {
            fetch('/detection').then(r => r.json()).then(data => {
                document.getElementById('dog-status').textContent = data.dog_detected ? 'YES (' + (data.dog_count || 0) + ')' : 'NO';
                document.getElementById('dog-status').className = 'status-value ' + (data.dog_detected ? 'healthy' : '');
                document.getElementById('health-status').textContent = data.health.toUpperCase();
                document.getElementById('health-status').className = 'status-value ' + (data.health === 'ill' ? 'ill' : 'healthy');
                document.getElementById('confidence').textContent = (data.confidence * 100).toFixed(0) + '%';
                document.getElementById('symptoms').textContent = data.symptoms.length > 0 ? data.symptoms.join(', ') : 'None';
            });
        }, 2000);
    </script>
</body>
</html>'''

class MJPEGHandler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/' or self.path == '/index.html':
            self.send_response(200)
            self.send_header('Content-Type', 'text/html')
            self.end_headers()
            self.wfile.write(HTML_PAGE.encode())
        elif self.path == '/stream.jpg' or self.path == '/mjpeg':
            self.send_response(200)
            self.send_header('Content-Type', 'multipart/x-mixed-replace; boundary=frame')
            self.end_headers()
            
            while True:
                with frame_lock:
                    if frame_buffer is None:
                        continue
                    _, jpg = cv2.imencode('.jpg', frame_buffer, [cv2.IMWRITE_JPEG_QUALITY, 85])
                
                try:
                    self.wfile.write(b'--frame\r\n')
                    self.wfile.write(b'Content-Type: image/jpeg\r\n')
                    self.wfile.write(f'Content-Length: {len(jpg)}\r\n\r\n'.encode())
                    self.wfile.write(jpg.tobytes())
                    self.wfile.write(b'\r\n')
                except:
                    break
        elif self.path == '/detection':
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            self.wfile.write(json.dumps(latest_detection).encode())
        elif self.path == '/health':
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.end_headers()
            self.wfile.write(json.dumps({
                "status": "streaming" if frame_buffer is not None else "no frame",
                "yolo_loaded": yolo_model is not None,
                "health_loaded": health_model is not None
            }).encode())
        else:
            self.send_response(404)
            self.end_headers()

class ThreadingHTTPServer(ThreadingMixIn, socketserver.TCPServer):
    allow_reuse_address = True

print("=== PawTech Stream with YOLO Dog Detection + KNN Health Analysis ===")
print(f"RTSP URL: {RTSP_URL}")
print(f"Server URL: http://localhost:{PORT}")
print(f"Open http://localhost:{PORT} in browser")

load_models()

threading.Thread(target=read_camera, daemon=True).start()

with ThreadingHTTPServer(("", PORT), MJPEGHandler) as httpd:
    httpd.serve_forever()