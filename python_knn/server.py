#!/usr/bin/env python3
"""
Local HTTP server for KNN-based dog health detection from IP camera frames.
This service receives camera frames, runs KNN analysis, and returns health predictions.
"""

import json
import base64
import io
import logging
import subprocess
import threading
from datetime import datetime
from pathlib import Path
from typing import Dict, Any, Tuple

import joblib
import numpy as np
import flask
from flask import Flask, request, jsonify
from PIL import Image
import cv2

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

app = Flask(__name__)

# Paths
MODEL_PATH = Path(__file__).parent / "models" / "dog_health_knn.joblib"
DATA_TEMPLATE_PATH = Path(__file__).parent / "data" / "dog_health_knn_template.csv"

# Global variables for model and preprocessing
model_bundle = None
feature_columns = []

def load_model():
    """Load the trained KNN model and feature information."""
    global model_bundle, feature_columns
    
    try:
        if not MODEL_PATH.exists():
            logger.error(f"Model file not found: {MODEL_PATH}")
            return False
            
        model_bundle = joblib.load(MODEL_PATH)
        feature_columns = model_bundle.get('feature_columns', [])
        logger.info(f"Model loaded successfully from {MODEL_PATH}")
        logger.info(f"Feature columns: {feature_columns}")
        return True
    except Exception as e:
        logger.error(f"Error loading model: {e}")
        return False

def extract_features_from_image(image: Image.Image) -> np.ndarray:
    """
    Extract features from an image for KNN prediction.
    Extracts the same features used during training: foam_ratio, red_eye_ratio, motion_ratio, edge_ratio, mean_saturation
    """
    import cv2
    
    # Convert PIL to OpenCV format
    img_array = np.array(image)
    if len(img_array.shape) == 3:
        img_bgr = cv2.cvtColor(img_array, cv2.COLOR_RGB2BGR)
        img_hsv = cv2.cvtColor(img_array, cv2.COLOR_RGB2HSV)
        img_gray = cv2.cvtColor(img_array, cv2.COLOR_RGB2GRAY)
    else:
        img_bgr = img_array
        img_hsv = cv2.cvtColor(img_array, cv2.COLOR_GRAY2HSV)
        img_gray = img_array
    
    # 1. foam_ratio - ratio of bright white pixels (foam/bubbles)
    # White pixels in HSV: high value, low saturation
    h, s, v = cv2.split(img_hsv)
    white_mask = (v > 200) & (s < 30)
    foam_ratio = np.sum(white_mask) / (img_array.shape[0] * img_array.shape[1])
    
    # 2. red_eye_ratio - ratio of red pixels (eye irritation/infection)
    # Red pixels in HSV: hue around 0 or 180
    red_mask1 = (h < 10) & (s > 50) & (v > 50)
    red_mask2 = (h > 170) & (s > 50) & (v > 50)
    red_mask = red_mask1 | red_mask2
    red_eye_ratio = np.sum(red_mask) / (img_array.shape[0] * img_array.shape[1])
    
    # 3. motion_ratio - standard difference from previous frame (simplified as edge density)
    # Since we don't have previous frame, use gradient magnitude as proxy for motion
    grad_x = cv2.Sobel(img_gray, cv2.CV_64F, 1, 0, ksize=3)
    grad_y = cv2.Sobel(img_gray, cv2.CV_64F, 0, 1, ksize=3)
    magnitude = np.sqrt(grad_x**2 + grad_y**2)
    motion_ratio = np.mean(magnitude) / 255.0  # Normalize
    
    # 4. edge_ratio - Canny edge density
    edges = cv2.Canny(img_gray, 50, 150)
    edge_ratio = np.sum(edges > 0) / (img_array.shape[0] * img_array.shape[1])
    
    # 5. mean_saturation - average saturation in HSV
    mean_saturation = np.mean(s) / 255.0  # Normalize
    
    # Return as 2D array for sklearn
    features = np.array([[foam_ratio, red_eye_ratio, motion_ratio, edge_ratio, mean_saturation]])
    return features

def predict_health_from_image(image_data: bytes) -> Dict[str, Any]:
    """
    Run KNN prediction on image data.
    
    Args:
        image_data: Raw image bytes
        
    Returns:
        Dictionary with prediction results
    """
    if model_bundle is None:
        return {
            "success": False,
            "error": "Model not loaded",
            "prediction": "unknown",
            "confidence": 0.0
        }
    
    try:
        # Convert bytes to PIL Image
        image = Image.open(io.BytesIO(image_data))
        
        # Extract features
        features = extract_features_from_image(image)
        
        # Make prediction
        model = model_bundle['model']
        prediction = model.predict(features)[0]
        probabilities = model.predict_proba(features)[0]
        
        # Get confidence (probability of predicted class)
        class_index = list(model.classes_).index(prediction)
        confidence = float(probabilities[class_index])
        
        return {
            "success": True,
            "prediction": prediction,
            "confidence": confidence,
            "probabilities": {
                str(cls): float(prob) 
                for cls, prob in zip(model.classes_, probabilities)
            }
        }
        
    except Exception as e:
        logger.error(f"Error during prediction: {e}")
        return {
            "success": False,
            "error": str(e),
            "prediction": "error",
            "confidence": 0.0
        }

@app.route('/health', methods=['GET'])
def health_check():
    """Health check endpoint."""
    return jsonify({
        "status": "healthy",
        "model_loaded": model_bundle is not None,
        "timestamp": datetime.now().isoformat()
    })

@app.route('/predict', methods=['POST'])
def predict_endpoint():
    """
    Endpoint to receive image data and return KNN prediction.
    
    Expects:
        - POST request with multipart/form-data containing 'image' file
        - OR JSON with 'image_base64' field containing base64-encoded image
        
    Returns:
        JSON with prediction results
    """
    try:
        image_data = None
        
        # Handle multipart file upload
        if 'image' in request.files:
            image_file = request.files['image']
            image_data = image_file.read()
        
        # Handle base64 encoded image in JSON
        elif request.is_json and 'image_base64' in request.json:
            image_data = base64.b64decode(request.json['image_base64'])
        
        # Handle raw image data
        elif request.data:
            image_data = request.data
            
        else:
            return jsonify({
                "success": False,
                "error": "No image data provided. Send as multipart file, JSON with image_base64, or raw data."
            }), 400
        
        # Run prediction
        result = predict_health_from_image(image_data)
        
        # Add timestamp
        result["timestamp"] = datetime.now().isoformat()
        
        return jsonify(result)
        
    except Exception as e:
        logger.error(f"Error in predict endpoint: {e}")
        return jsonify({
            "success": False,
            "error": str(e),
            "timestamp": datetime.now().isoformat()
        }), 500

@app.route('/model_info', methods=['GET'])
def model_info():
    """Return information about the loaded model."""
    if model_bundle is None:
        return jsonify({
            "success": False,
            "error": "Model not loaded"
        }), 500
    
    try:
        info = {
            "success": True,
            "model_type": type(model_bundle['model']).__name__,
            "feature_columns": feature_columns,
            "classes": list(model_bundle['model'].classes_),
            "metadata": model_bundle.get('metadata', {}),
            "timestamp": datetime.now().isoformat()
        }
        return jsonify(info)
    except Exception as e:
        return jsonify({
            "success": False,
            "error": str(e)
        }), 500

# RTSP to HLS Configuration
RTSP_URL = "rtsp://192.168.1.156:554/stream"
HLS_OUTPUT_DIR = Path(__file__).parent / "hls_streams"
HLS_OUTPUT_PATH = HLS_OUTPUT_DIR / "stream.m3u8"
ffmpeg_process = None

# API Server endpoint
API_SERVER = "http://192.168.1.118:8080"
STATION_ID = 3

def ensure_hls_dir():
    HLS_OUTPUT_DIR.mkdir(exist_ok=True)

def start_rtsp_to_hls():
    global ffmpeg_process
    ensure_hls_dir()
    
    for f in HLS_OUTPUT_DIR.glob("*.ts"):
        f.unlink()
    for f in HLS_OUTPUT_DIR.glob("*.m3u8"):
        f.unlink()
    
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

def stop_rtsp_to_hls():
    global ffmpeg_process
    if ffmpeg_process:
        ffmpeg_process.terminate()
        ffmpeg_process.wait()
        logger.info("HLS stream stopped")

@app.route('/stream/start', methods=['POST'])
def stream_start():
    """Start the RTSP to HLS stream."""
    global ffmpeg_process
    if ffmpeg_process and ffmpeg_process.poll() is None:
        return jsonify({"status": "already_running"})
    
    threading.Thread(target=start_rtsp_to_hls, daemon=True).start()
    return jsonify({"status": "started"})

@app.route('/stream/stop', methods=['POST'])
def stream_stop():
    """Stop the RTSP to HLS stream."""
    stop_rtsp_to_hls()
    return jsonify({"status": "stopped"})

@app.route('/stream.m3u8')
def serve_hls_playlist():
    """Serve HLS playlist."""
    ensure_hls_dir()
    if HLS_OUTPUT_PATH.exists():
        return flask.send_file(HLS_OUTPUT_PATH, mimetype='application/vnd.apple.mpegurl')
    return "Stream not available", 404

@app.route('/hls/<path:filename>')
def serve_hls_file(filename):
    """Serve HLS segments."""
    ensure_hls_dir()
    file_path = HLS_OUTPUT_DIR / filename
    if file_path.exists():
        if filename.endswith('.ts'):
            return flask.send_file(file_path, mimetype='video/mp2t')
        elif filename.endswith('.m3u8'):
            return flask.send_file(file_path, mimetype='application/vnd.apple.mpegurl')
    return "File not found", 404

@app.route('/stream/status', methods=['GET'])
def stream_status():
    """Get stream status."""
    global ffmpeg_process
    running = ffmpeg_process and ffmpeg_process.poll() is None
    return jsonify({
        "running": running,
        "url": "/stream.m3u8"
    })

if __name__ == '__main__':
    import subprocess
    # Load model on startup
    if load_model():
        ensure_hls_dir()
        logger.info("Starting server at http://localhost:8080")
        logger.info("HLS Stream URL: http://localhost:8080/stream.m3u8")
        app.run(host='0.0.0.0', port=8080, debug=False, threaded=True)
    else:
        logger.error("Failed to load model. Exiting.")
        exit(1)