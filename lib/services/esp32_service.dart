import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Service for communicating with ESP32 IoT devices via local HTTP
class Esp32Service {
  final String _baseUrl;
  final Duration _timeout;

  Esp32Service({
    String baseUrl = 'http://192.168.1.100:8080',  // ESP32 server IP and port
    Duration timeout = const Duration(seconds: 5),
  })  : _baseUrl = baseUrl,
        _timeout = timeout;

  /// Send telemetry data from ESP32 (similar to dev4 endpoint)
  ///
  /// [data] should be a map containing the telemetry fields
  /// Returns true if successful, false otherwise
  Future<bool> sendTelemetry(Map<String, dynamic> data) async {
    try {
      // Ensure we have required fields
      if (!_validateTelemetryData(data)) {
        if (kDebugMode) {
          print('Invalid telemetry data: missing required fields');
        }
        return false;
      }

      final response = await http.post(
        Uri.parse('$_baseUrl/api/iot/telemetry'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      ).timeout(_timeout);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (kDebugMode) {
          print('Telemetry sent successfully: ${response.body}');
        }
        return true;
      } else {
        if (kDebugMode) {
          print('Failed to send telemetry: ${response.statusCode} - ${response.body}');
        }
        return false;
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Error sending telemetry: $e');
        print(stackTrace);
      }
      return false;
    }
  }

  /// Send heartbeat from ESP32 (similar to dev4 endpoint)
  ///
  /// [deviceId] is the unique identifier of the ESP32 device
  /// Returns true if successful, false otherwise
  Future<bool> sendHeartbeat(String deviceId) async {
    try {
      if (deviceId.isEmpty) {
        if (kDebugMode) {
          print('Device ID cannot be empty');
        }
        return false;
      }

      final response = await http.post(
        Uri.parse('$_baseUrl/api/iot/health/$deviceId'),
      ).timeout(_timeout);

      if (response.statusCode == 200) {
        if (kDebugMode) {
          print('Heartbeat sent successfully for device: $deviceId');
        }
        return true;
      } else {
        if (kDebugMode) {
          print('Failed to send heartbeat: ${response.statusCode} - ${response.body}');
        }
        return false;
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('Error sending heartbeat: $e');
        print(stackTrace);
      }
      return false;
    }
  }

  /// Validate that the telemetry data has the minimum required fields
  bool _validateTelemetryData(Map<String, dynamic> data) {
    // Required fields based on the ESP32 code in dev4
    final requiredFields = ['stationId', 'device_id', 'temperature', 'humidity'];
    
    for (final field in requiredFields) {
      if (!data.containsKey(field) || data[field] == null) {
        return false;
      }
    }
    
    return true;
  }
}