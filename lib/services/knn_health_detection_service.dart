import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Service for communicating with the local KNN-based dog health detection server
class KnnHealthDetectionService {
  final String _baseUrl;
  final Duration _timeout;

  KnnHealthDetectionService({
    String baseUrl = 'http://192.168.1.100:5000',  // Default to local network IP
    Duration timeout = const Duration(seconds: 10),
  })  : _baseUrl = baseUrl,
        _timeout = timeout;

  /// Check if the KNN server is healthy and the model is loaded
  Future<bool> isServerHealthy() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/health'),
      ).timeout(_timeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['model_loaded'] == true;
      }
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Error checking server health: $e');
        print(stackTrace);
      }
      return false;
    }
  }

  /// Get information about the loaded KNN model
  Future<Map<String, dynamic>?> getModelInfo() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/model_info'),
      ).timeout(_timeout);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Error getting model info: $e');
        print(stackTrace);
      }
      return null;
    }
  }

  /// Analyze an image for dog health conditions using the KNN model
  ///
  /// Returns a map with prediction results or null if failed
  Future<Map<String, dynamic>?> analyzeImage(Uint8List imageBytes) async {
    try {
      // Prepare the multipart request
      final request = http.MultipartRequest('POST', Uri.parse('$_baseUrl/predict'))
        ..files.add(
          http.MultipartFile.fromBytes(
            'image',
            imageBytes,
            filename: 'frame.jpg',
          ),
        );

      // Send the request
      final streamedResponse = await request.send().timeout(_timeout);
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          return {
            'prediction': data['prediction'],
            'confidence': (data['confidence'] as num).toDouble(),
            'probabilities': Map<String, double>.from(
              data['probabilities']?.map((key, value) => MapEntry(key, value as num)) ?? {},
            ),
            'timestamp': data['timestamp'],
          };
        }
      }

      if (kDebugMode) {
        print('Image analysis failed: ${response.statusCode} - ${response.body}');
      }
      return null;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Error analyzing image: $e');
        print(stackTrace);
      }
      return null;
    }
  }

  /// Analyze a base64-encoded image for dog health conditions
  ///
  /// Returns a map with prediction results or null if failed
  Future<Map<String, dynamic>?> analyzeBase64Image(String base64Image) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/predict'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'image_base64': base64Image,
        }),
      ).timeout(_timeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          return {
            'prediction': data['prediction'],
            'confidence': (data['confidence'] as num).toDouble(),
            'probabilities': Map<String, double>.from(
              data['probabilities']?.map((key, value) => MapEntry(key, value as num)) ?? {},
            ),
            'timestamp': data['timestamp'],
          };
        }
      }

      if (kDebugMode) {
        print('Base64 image analysis failed: ${response.statusCode} - ${response.body}');
      }
      return null;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Error analyzing base64 image: $e');
        print(stackTrace);
      }
      return null;
    }
  }
}