#!/usr/bin/env python3
"""
IoT Server - Receives ESP32 telemetry data and stores in Firestore.
Provides API for Flutter app to fetch IoT sensor data.
"""

import os
import json
import logging
from datetime import datetime
from pathlib import Path

import flask
from flask import Flask, request, jsonify
from flask_cors import CORS
import firebase_admin
from firebase_admin import credentials, firestore

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

app = Flask(__name__)
CORS(app)

SERVICE_ACCOUNT_PATH = Path(__file__).parent / "serviceAccountKey.json"
FIRESTORE_COLLECTION = "iot_telemetry"
USE_MOCK = os.environ.get("FIREBASE_MOCK", "false").lower() == "true"

db = None
mock_telemetry = []


def init_firebase():
    """Initialize Firebase Admin SDK."""
    global db

    if USE_MOCK:
        logger.info("Using mock Firebase (FIREBASE_MOCK=true)")
        return

    if not SERVICE_ACCOUNT_PATH.exists():
        logger.error(f"Firebase credentials not found: {SERVICE_ACCOUNT_PATH}")
        raise FileNotFoundError(f"Service account key not found at {SERVICE_ACCOUNT_PATH}")

    try:
        with open(SERVICE_ACCOUNT_PATH) as f:
            key_data = json.load(f)
    except json.JSONDecodeError as e:
        logger.error(f"Invalid JSON in service account file: {e}")
        raise ValueError(f"serviceAccountKey.json must be valid JSON. Current content has placeholders.") from e

    cred = credentials.Certificate(key_data)

    if not firebase_admin._apps:
        firebase_admin.initialize_app(cred)

    db = firestore.client()
    logger.info("Firebase initialized successfully")


@app.route('/api/iot/telemetry', methods=['POST'])
def receive_telemetry():
    """Receive telemetry data from ESP32."""
    try:
        data = request.get_json()
        
        if not data:
            return jsonify({"error": "No data provided"}), 400
        
        station_id = data.get('stationId')
        device_id = data.get('device_id')
        temperature = data.get('temperature', 0)
        humidity = data.get('humidity', 0)
        distance = data.get('distance', 0)
        dog_detected = data.get('dog_detected', False)
        
        doc_data = {
            'stationId': station_id,
            'deviceId': device_id,
            'temperature': float(temperature),
            'humidity': float(humidity),
            'distance': float(distance),
            'dogDetected': bool(dog_detected),
            'timestamp': datetime.now().isoformat()
        }
        
        if USE_MOCK:
            mock_telemetry.append(doc_data)
            logger.info(f"[MOCK] Telemetry stored: {doc_data}")
        else:
            doc_ref = db.collection(FIRESTORE_COLLECTION).document()
            doc_ref.set(doc_data)
            logger.info(f"Telemetry stored: station={station_id}, temp={temperature}, dist={distance}")
        
        return jsonify({"status": "success", "message": "Telemetry stored", "data": doc_data}), 200
        
    except Exception as e:
        logger.error(f"Error storing telemetry: {e}")
        return jsonify({"error": str(e)}), 500


@app.route('/api/iot/telemetry/<int:station_id>', methods=['GET'])
def get_telemetry(station_id):
    """Get latest telemetry data for a station."""
    try:
        if USE_MOCK:
            matching = [t for t in mock_telemetry if t.get('stationId') == station_id]
            data = matching[-1] if matching else None
        else:
            docs = db.collection(FIRESTORE_COLLECTION) \
                .where('stationId', '==', station_id) \
                .order_by('timestamp', direction=firestore.Query.DESCENDING) \
                .limit(1) \
                .get()
            
            if not docs:
                data = None
            else:
                data = docs[0].to_dict()
        
        if not data:
            return jsonify({
                'stationId': station_id,
                'temperature': None,
                'humidity': None,
                'distance': None,
                'dogDetected': None,
                'timestamp': None
            }), 200
        
        return jsonify({
            'stationId': data.get('stationId'),
            'deviceId': data.get('deviceId'),
            'temperature': data.get('temperature'),
            'humidity': data.get('humidity'),
            'distance': data.get('distance'),
            'dogDetected': data.get('dogDetected'),
            'timestamp': data.get('timestamp')
        }), 200
        
    except Exception as e:
        logger.error(f"Error fetching telemetry: {e}")
        return jsonify({"error": str(e)}), 500


@app.route('/api/iot/telemetry/<int:station_id>/history', methods=['GET'])
def get_telemetry_history(station_id):
    """Get telemetry history for a station (last N records)."""
    try:
        limit = request.args.get('limit', 10, type=int)
        
        if USE_MOCK:
            matching = [t for t in mock_telemetry if t.get('stationId') == station_id]
            records = matching[-limit:] if matching else []
        else:
            docs = db.collection(FIRESTORE_COLLECTION) \
                .where('stationId', '==', station_id) \
                .order_by('timestamp', direction=firestore.Query.DESCENDING) \
                .limit(limit) \
                .get()
            
            records = []
            for doc in docs:
                data = doc.to_dict()
                records.append({
                    'stationId': data.get('stationId'),
                    'deviceId': data.get('deviceId'),
                    'temperature': data.get('temperature'),
                    'humidity': data.get('humidity'),
                    'distance': data.get('distance'),
                    'dogDetected': data.get('dogDetected'),
                    'timestamp': data.get('timestamp')
                })
        
        return jsonify(records), 200
        
    except Exception as e:
        logger.error(f"Error fetching telemetry history: {e}")
        return jsonify({"error": str(e)}), 500


@app.route('/api/iot/health', methods=['GET'])
def health_check():
    """Heartbeat endpoint for ESP32."""
    return jsonify({"status": "ok", "timestamp": datetime.now().isoformat()}), 200


@app.route('/api/iot/status', methods=['GET'])
def status():
    """Server status endpoint."""
    return jsonify({
        "status": "running",
        "service": "IoT Server",
        "firebase": "mock mode" if USE_MOCK else ("connected" if db else "disconnected")
    }), 200


@app.route('/api/iot/mock/generate', methods=['POST'])
def generate_mock_data():
    """Generate sample telemetry data for testing."""
    global mock_telemetry
    import random
    
    for station_id in range(1, 4):
        mock_telemetry.append({
            'stationId': station_id,
            'deviceId': f"esp32_{station_id}",
            'temperature': round(random.uniform(20, 30), 1),
            'humidity': round(random.uniform(40, 60), 1),
            'distance': round(random.uniform(5, 50), 1),
            'dogDetected': random.choice([True, False]),
            'timestamp': datetime.now().isoformat()
        })
    
    return jsonify({"status": "success", "count": 3}), 200


if __name__ == '__main__':
    init_firebase()
    app.run(host='0.0.0.0', port=8080, debug=True)