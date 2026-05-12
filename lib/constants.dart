class AppConstants {
  // Station IP Address - Change this to your ESP32 IP
  static const String stationIp = '192.168.1.118';
  
  // Station API Ports
  static const String streamPort = '8090';
  static const String detectionPort = '8091';
  static const String iotPort = '8080';
  
  // URLs
  static String get streamUrl => 'http://$stationIp:$streamPort/stream.m3u8';
  static String get detectionUrl => 'http://$stationIp:$detectionPort/detection';
  static String get iotTelemetryUrl => 'http://$stationIp:$iotPort/api/iot/telemetry';
}