#!/usr/bin/env python3
"""
Test script to verify the KNN model and server setup.
"""

import json
import base64
from pathlib import Path
from PIL import Image, ImageDraw
import numpy as np

def create_test_image():
    """Create a simple test image for verification."""
    # Create a blank image
    img = Image.new('RGB', (224, 224), color='white')
    draw = ImageDraw.Draw(img)
    
    # Draw some shapes to simulate features
    # Draw a red circle (to increase red_eye_ratio)
    draw.ellipse([50, 50, 174, 174], fill='red', outline='red')
    
    # Add some white dots (to increase foam_ratio)
    for i in range(10):
        x, y = 20 + i*20, 20 + i*15
        draw.ellipse([x-2, y-2, x+2, y+2], fill='white', outline='white')
    
    return img

def test_model_loading():
    """Test that the model loads correctly."""
    import joblib
    
    model_path = Path(__file__).parent / "models" / "dog_health_knn.joblib"
    if not model_path.exists():
        print(f"❌ Model file not found: {model_path}")
        return False
    
    try:
        model_bundle = joblib.load(model_path)
        print("✅ Model loaded successfully")
        print(f"   Feature columns: {model_bundle.get('feature_columns', [])}")
        print(f"   Model classes: {getattr(model_bundle.get('model'), 'classes_', 'Unknown')}")
        return True
    except Exception as e:
        print(f"❌ Error loading model: {e}")
        return False

def test_feature_extraction():
    """Test feature extraction on a sample image."""
    try:
        from server import extract_features_from_image
        
        # Create test image
        img = create_test_image()
        
        # Extract features
        features = extract_features_from_image(img)
        
        print("✅ Feature extraction successful")
        print(f"   Features shape: {features.shape}")
        print(f"   Feature values: {features[0]}")
        print(f"   Expected features: foam_ratio, red_eye_ratio, motion_ratio, edge_ratio, mean_saturation")
        return True
    except Exception as e:
        print(f"❌ Error in feature extraction: {e}")
        return False

def test_prediction():
    """Test end-to-end prediction."""
    try:
        # Import and initialize model like the server does
        from server import load_model, predict_health_from_image
        
        # Load model first
        if not load_model():
            print("   ❌ Failed to load model")
            return False
        
        # Create test image
        img = create_test_image()
        
        # Convert to bytes
        img_bytes = io.BytesIO()
        img.save(img_bytes, format='JPEG')
        img_data = img_bytes.getvalue()
        
        # Run prediction
        result = predict_health_from_image(img_data)
        
        print("✅ Prediction successful")
        print(f"   Success: {result.get('success')}")
        if result.get('success'):
            print(f"   Prediction: {result.get('prediction')}")
            print(f"   Confidence: {result.get('confidence'):.4f}")
        else:
            print(f"   Error: {result.get('error')}")
        return result.get('success', False)
    except Exception as e:
        print(f"❌ Error in prediction: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == '__main__':
    import io
    import sys
    import os
    
    # Add current directory to path
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    
    print("🧪 Testing KNN Dog Health Detection Setup")
    print("=" * 50)
    
    tests = [
        ("Model Loading", test_model_loading),
        ("Feature Extraction", test_feature_extraction),
        ("Prediction", test_prediction)
    ]
    
    passed = 0
    total = len(tests)
    
    for name, test_func in tests:
        print(f"\n📋 {name}:")
        if test_func():
            passed += 1
        print()
    
    print("=" * 50)
    print(f"📊 Results: {passed}/{total} tests passed")
    
    if passed == total:
        print("🎉 All tests passed! The setup is ready to use.")
        sys.exit(0)
    else:
        print("⚠️  Some tests failed. Please check the setup.")
        sys.exit(1)