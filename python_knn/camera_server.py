#!/usr/bin/env python3
"""
Dog Detection + Health Analysis + RTSP to HLS for PawTech
Similar to dev4 project - runs dog detection, health KNN, and streams to HLS
"""

import argparse
import base64
import cv2
import flask
import json
import logging
import os
import subprocess
import threading
import time
import numpy as np
from datetime import datetime
from pathlib import Path
from typing import Any, Optional

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

# Configuration
RTSP_URL = "rtsp://192.168.1.156:554/stream"
HLS_OUTPUT_DIR = Path(__file__).resolve().parent / "hls_streams"
HLS_OUTPUT_PATH = HLS_OUTPUT_DIR / "stream.m3u8"
logger.info(f"HLS Output Directory: {HLS_OUTPUT_DIR}")
logger.info(f"HLS Output Path: {HLS_OUTPUT_PATH}")

# API Configuration
API_SERVER = "http://192.168.1.118:8080"
STATION_ID = 3
DEVICE_ID = "CAM_001"

# Model paths
YOLO_MODEL_PATH = Path(__file__).parent / "models" / "yolov8n.pt"
HEALTH_MODEL_PATH = Path(__file__).parent / "models" / "dog_health_knn.joblib"
HEALTH_FEATURE_COLUMNS = ["foam_ratio", "red_eye_ratio", "motion_ratio", "edge_ratio", "mean_saturation"]

# Global
ffmpeg_process = None
cap = None
health_model = None
yolo_model = None


def ensure_hls_dir():
    logger.info(f"Ensuring HLS directory exists: {HLS_OUTPUT_DIR}")
    HLS_OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    for f in HLS_OUTPUT_DIR.glob("*.ts"):
        f.unlink()
    for f in HLS_OUTPUT_DIR.glob("*.m3u8"):
        f.unlink()


def start_rtsp_to_hls():
    global ffmpeg_process
    ensure_hls_dir()
    
    ffmpeg_cmd = [
        "ffmpeg",
        "-rtsp_transport", "tcp",
        "-i", RTSP_URL,
        "-c:v", "libx264",
        "-preset", "ultrafast",
        "-tune", "zerolatency",
        "-b:v", "800k",
        "-max_delay", "500000",
        "-f", "hls",
        "-hls_time", "1",
        "-hls_list_size", "3",
        "-hls_flags", "delete_segments",
        "-hls_segment_filename", str(HLS_OUTPUT_DIR / "segment_%03d.ts"),
        str(HLS_OUTPUT_PATH)
    ]
    
    logger.info("Starting RTSP to HLS conversion...")
    ffmpeg_process = subprocess.Popen(ffmpeg_cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    logger.info("HLS stream started")


def load_yolo_model():
    global yolo_model
    try:
        from ultralytics import YOLO
        if YOLO_MODEL_PATH.exists():
            yolo_model = YOLO(str(YOLO_MODEL_PATH))
            logger.info(f"YOLOv8 model loaded from {YOLO_MODEL_PATH}")
            return True
        else:
            logger.warning(f"YOLO model not found: {YOLO_MODEL_PATH}")
    except Exception as e:
        logger.warning(f"Could not load YOLO model: {e}")
    return False


def load_health_model():
    global health_model
    try:
        import joblib
        if HEALTH_MODEL_PATH.exists():
            loaded = joblib.load(HEALTH_MODEL_PATH)
            if isinstance(loaded, dict) and "model" in loaded:
                health_model = loaded["model"]
            else:
                health_model = loaded
            logger.info(f"Health model loaded from {HEALTH_MODEL_PATH}")
            return True
    except Exception as e:
        logger.warning(f"Could not load health model: {e}")
    return False


def extract_health_features(frame) -> dict:
    """Extract health features from frame (same as dev4)"""
    try:
        img_hsv = cv2.cvtColor(frame, cv2.COLOR_BGR2HSV)
        img_gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
        h, s, v = cv2.split(img_hsv)
        
        # foam_ratio
        white_mask = (v > 200) & (s < 30)
        foam_ratio = float(np.sum(white_mask) / (frame.shape[0] * frame.shape[1]))
        
        # red_eye_ratio
        red_mask1 = (h < 10) & (s > 50) & (v > 50)
        red_mask2 = (h > 170) & (s > 50) & (v > 50)
        red_eye_ratio = float(np.sum(red_mask1 | red_mask2) / (frame.shape[0] * frame.shape[1]))
        
        # motion_ratio (gradient)
        grad_x = cv2.Sobel(img_gray, cv2.CV_64F, 1, 0, ksize=3)
        grad_y = cv2.Sobel(img_gray, cv2.CV_64F, 0, 1, ksize=3)
        magnitude = np.sqrt(grad_x**2 + grad_y**2)
        motion_ratio = float(np.mean(magnitude) / 255.0)
        
        # edge_ratio
        edges = cv2.Canny(img_gray, 50, 150)
        edge_ratio = float(np.sum(edges > 0) / (frame.shape[0] * frame.shape[1]))
        
        # mean_saturation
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


def predict_health(features: dict) -> dict:
    """Predict health status using KNN model"""
    if health_model is None:
        return {"prediction": "healthy", "confidence": 0.75, "symptoms": []}
    
    try:
        import joblib
        import numpy as np
        
        feature_vector = np.array([[features.get(col, 0.0) for col in HEALTH_FEATURE_COLUMNS]], dtype=np.float32)
        prediction = health_model.predict(feature_vector)[0]
        
        result = {"prediction": str(prediction), "confidence": 0.70, "symptoms": []}
        
        if hasattr(health_model, "predict_proba"):
            probabilities = health_model.predict_proba(feature_vector)[0]
            classes = getattr(health_model, "classes_", None)
            if classes is not None:
                idx = list(classes).index(prediction) if prediction in classes else 0
                result["confidence"] = float(probabilities[idx])
        
        # Add symptoms based on features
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


def send_detection_to_api(detection_data: dict):
    """Send detection results to PawTech API (standalone mode - disabled)"""
    pass  # API disabled for standalone mode

def send_health_alert(health_data: dict):
    """Send health alert to API (standalone mode - disabled)"""
    pass  # API disabled for standalone mode


def process_camera_stream():
    """Main camera processing loop with YOLOv8 dog detection + KNN health analysis"""
    global cap
    
    logger.info("Initializing camera stream...")
    
    # OpenCV capture
    cap = cv2.VideoCapture(RTSP_URL)
    cap.set(cv2.CAP_PROP_BUFFERSIZE, 1)
    
    last_detection_time = 0
    last_iot_time = 0
    detection_interval = 2.0
    iot_interval = 10.0
    frame_count = 0
    
    while True:
        if cap is None or not cap.isOpened():
            logger.warning("Camera disconnected, reconnecting...")
            cap = cv2.VideoCapture(RTSP_URL)
            time.sleep(2)
            continue
        
        ret, frame = cap.read()
        if not ret or frame is None:
            logger.warning("Failed to read frame, retrying...")
            time.sleep(1)
            continue
        
        frame_count += 1
        current_time = time.time()
        
        if current_time - last_detection_time >= detection_interval:
            last_detection_time = current_time
            
            dog_detected = False
            detections_count = 0
            
            # YOLOv8 dog detection
            if yolo_model is not None:
                try:
                    results = yolo_model(frame, conf=0.35, verbose=False)
                    for r in results:
                        boxes = r.boxes
                        for box in boxes:
                            cls = int(box.cls[0])
                            conf = float(box.conf[0])
                            # class 0 = dog in COCO
                            if cls == 16:  # dog class in COCO
                                dog_detected = True
                                detections_count += 1
                                logger.info(f"YOLO detected dog (class {cls}), confidence: {conf:.2f}")
                except Exception as e:
                    logger.error(f"YOLO detection error: {e}")
            
            # Extract health features from current frame
            features = extract_health_features(frame)
            
            # Predict health using KNN
            health_result = predict_health(features)
            
            logger.info(f"Frame {frame_count} - Dogs detected: {detections_count}, Health: {health_result['prediction']} (conf: {health_result['confidence']:.2f})")
            
            # Prepare detection data
            detection_data = {
                "station_id": STATION_ID,
                "device_id": DEVICE_ID,
                "timestamp": datetime.now().isoformat(),
                "dog_detected": dog_detected,
                "detections_count": detections_count,
                "health_prediction": health_result["prediction"],
                "confidence": health_result["confidence"],
                "symptoms": health_result.get("symptoms", []),
                "features": features
            }
            
            # Send to API
            send_detection_to_api(detection_data)
            
            # Send health alert if ill
            if health_result["prediction"] == "ill" and health_result["confidence"] > 0.6:
                alert_data = {
                    "station_id": STATION_ID,
                    "device_id": DEVICE_ID,
                    "timestamp": datetime.now().isoformat(),
                    "alert_type": "health",
                    "message": f"Dog health issue detected: {', '.join(health_result.get('symptoms', []))}",
                    "severity": "high"
                }
                send_health_alert(alert_data)
        
        # Send IoT data periodically
        if current_time - last_iot_time >= iot_interval:
            last_iot_time = current_time
            iot_data = {
                "station_id": STATION_ID,
                "device_id": DEVICE_ID,
                "timestamp": datetime.now().isoformat(),
                "camera_status": "online",
                "stream_fps": frame_count / iot_interval
            }
            send_detection_to_api(iot_data)
        
        time.sleep(0.1)


def run_server():
    """Run Flask server with HLS endpoints"""
    from flask import Flask, jsonify, send_file, send_from_directory
    
    app = Flask(__name__, static_folder=None)
    
    HLS_DIR = "/Users/saber/Desktop/pawtech-mobile/pawtech-5w1tfs/python_knn/hls_streams"
    
    @app.route('/<path:path>')
    def serve_hls_files(path):
        return send_from_directory(HLS_DIR, path)
    
    @app.route('/')
    def index():
        return '''<!DOCTYPE html>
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
</html>'''
    
    @app.route('/health')
    def health():
        return jsonify({"status": "ok", "stream": "running", "yolo_loaded": yolo_model is not None, "health_loaded": health_model is not None})
    
    @app.route('/stream.m3u8')
    def serve_hls():
        import os
        full_path = "/Users/saber/Desktop/pawtech-mobile/pawtech-5w1tfs/python_knn/hls_streams/stream.m3u8"
        logger.info(f"Serving HLS from absolute path: {full_path}, exists: {os.path.exists(full_path)}")
        if os.path.exists(full_path):
            return flask.send_file(full_path, mimetype='application/vnd.apple.mpegurl')
        return "Stream not available", 404
    
    @app.route('/hls/<path:filename>')
    def serve_hls_file(filename):
        import os
        full_path = f"/Users/saber/Desktop/pawtech-mobile/pawtech-5w1tfs/python_knn/hls_streams/{filename}"
        logger.info(f"Serving HLS segment: {full_path}, exists: {os.path.exists(full_path)}")
        if os.path.exists(full_path):
            if filename.endswith('.ts'):
                return flask.send_file(full_path, mimetype='video/mp2t')
            elif filename.endswith('.m3u8'):
                return flask.send_file(full_path, mimetype='application/vnd.apple.mpegurl')
        return "File not found", 404
    
    @app.route('/<path:filename>.ts')
    def serve_ts_file(filename):
        import os
        full_path = f"/Users/saber/Desktop/pawtech-mobile/pawtech-5w1tfs/python_knn/hls_streams/{filename}.ts"
        logger.info(f"Serving .ts file: {full_path}, exists: {os.path.exists(full_path)}")
        if os.path.exists(full_path):
            return flask.send_file(full_path, mimetype='video/mp2t')
        return "File not found", 404
    
    @app.route('/stream/status')
    def stream_status():
        global ffmpeg_process
        running = ffmpeg_process and ffmpeg_process.poll() is None
        return jsonify({"running": running, "url": "/stream.m3u8"})
    
    @app.route('/stream/start', methods=['POST'])
    def stream_start():
        threading.Thread(target=start_rtsp_to_hls, daemon=True).start()
        return jsonify({"status": "started"})
    
    logger.info(f"Starting Flask server on port 8090...")
    app.run(host='0.0.0.0', port=8090, debug=False, threaded=True)


def main():
    logger.info("=== PawTech Camera + YOLOv8 Dog Detection + Health KNN ===")
    logger.info(f"RTSP URL: {RTSP_URL}")
    logger.info(f"API Server: {API_SERVER}")
    logger.info(f"HLS Stream URL: http://localhost:8090/stream.m3u8")
    
    # Ensure HLS directory
    ensure_hls_dir()
    
    # Load YOLOv8 model for dog detection
    load_yolo_model()
    
    # Load KNN health model
    load_health_model()
    
    # Start HLS streaming in background
    start_rtsp_to_hls()
    
    # Run Flask server + camera processing in parallel
    import threading
    
    # Start camera processing in background thread
    camera_thread = threading.Thread(target=process_camera_stream, daemon=True)
    camera_thread.start()
    
    # Run Flask server in main thread
    run_server()


if __name__ == "__main__":
    main()