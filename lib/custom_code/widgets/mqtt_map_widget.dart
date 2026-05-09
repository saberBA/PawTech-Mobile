// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/widgets/index.dart';

// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:typed_data';
import 'dart:convert';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latlong2;

class MqttMapWidget extends StatefulWidget {
  const MqttMapWidget({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<MqttMapWidget> createState() => _MqttMapWidgetState();
}

class _MqttMapWidgetState extends State<MqttMapWidget> {
  html.WebSocket? _socket;
  final MapController _mapController = MapController();

  double _lat = 36.8065;
  double _lng = 10.1815;
  String _status = 'Connecting...';
  bool _connected = false;
  String _lastUpdated = '--:--:--';

  static const String _brokerUrl = 'wss://broker.hivemq.com:8884/mqtt';
  static const String _topic = 'ziptag/gps/location';

  @override
  void initState() {
    super.initState();
    _connect();
  }

  void _connect() {
    try {
      _socket = html.WebSocket(_brokerUrl);
      _socket!.binaryType = 'arraybuffer';

      _socket!.onOpen.listen((_) {
        if (!mounted) return;
        setState(() {
          _connected = true;
          _status = 'Connected';
        });
        _sendMqttConnect();
      });

      _socket!.onMessage.listen((event) {
        _handleMessage(event.data);
      });

      _socket!.onError.listen((_) {
        if (!mounted) return;
        setState(() {
          _connected = false;
          _status = 'Error';
        });
      });

      _socket!.onClose.listen((e) {
        if (!mounted) return;
        setState(() {
          _connected = false;
          _status = 'Reconnecting...';
        });
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) _connect();
        });
      });
    } catch (e) {
      setState(() {
        _connected = false;
        _status = 'Failed';
      });
    }
  }

  void _sendMqttConnect() {
    final clientId = 'flutter_${DateTime.now().millisecondsSinceEpoch}';
    final clientIdBytes = utf8.encode(clientId);
    final payload = <int>[
      0x10,
      0,
      0x00,
      0x04,
      0x4D,
      0x51,
      0x54,
      0x54,
      0x04,
      0x02,
      0x00,
      0x3C,
      0x00,
      clientIdBytes.length,
      ...clientIdBytes,
    ];
    payload[1] = payload.length - 2;
    _socket!.send(Uint8List.fromList(payload).buffer);
  }

  void _sendMqttSubscribe() {
    final topicBytes = utf8.encode(_topic);
    final payload = <int>[
      0x82,
      0,
      0x00,
      0x01,
      0x00,
      topicBytes.length,
      ...topicBytes,
      0x00,
    ];
    payload[1] = payload.length - 2;
    _socket!.send(Uint8List.fromList(payload).buffer);
  }

  void _handleMessage(dynamic data) {
    if (data is ByteBuffer) {
      final bytes = Uint8List.view(data);
      _processMqttPacket(bytes);
    }
  }

  void _processMqttPacket(Uint8List bytes) {
    if (bytes.isEmpty) return;
    final packetType = (bytes[0] >> 4) & 0x0F;
    switch (packetType) {
      case 2:
        _sendMqttSubscribe();
        break;
      case 3:
        _parsePublish(bytes);
        break;
    }
  }

  void _parsePublish(Uint8List bytes) {
    try {
      int index = 1;
      int multiplier = 1;
      int remainingLength = 0;
      int encodedByte;
      do {
        encodedByte = bytes[index++];
        remainingLength += (encodedByte & 127) * multiplier;
        multiplier *= 128;
      } while ((encodedByte & 128) != 0);

      final topicLength = (bytes[index] << 8) | bytes[index + 1];
      index += 2 + topicLength;

      final payloadBytes = bytes.sublist(index);
      final payload = utf8.decode(payloadBytes);
      final data = jsonDecode(payload);

      if (!mounted) return;
      setState(() {
        _lat = (data['lat'] as num?)?.toDouble() ?? _lat;
        _lng = (data['lng'] as num?)?.toDouble() ?? _lng;
        _lastUpdated = DateTime.now().toIso8601String().substring(11, 19);
      });

      _mapController.move(
        latlong2.LatLng(_lat, _lng),
        _mapController.camera.zoom,
      );
    } catch (e) {
      // silent
    }
  }

  @override
  void dispose() {
    _socket?.close();
    super.dispose();
  }

  Widget _infoCard({
    required IconData icon,
    required String label,
    required String value,
    required Color iconColor,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 14, color: iconColor),
                const SizedBox(width: 5),
                Text(label,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade500,
                      letterSpacing: 0.5,
                    )),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A2E),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? double.infinity,
      height: widget.height ?? 600,
      child: Column(
        children: [
          // ── TOP STATUS BAR ────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A2E),
            ),
            child: Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: _connected
                        ? Colors.green.withOpacity(0.15)
                        : Colors.red.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _connected ? Colors.green : Colors.red,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: _connected ? Colors.green : Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _status,
                        style: TextStyle(
                          color: _connected ? Colors.green : Colors.red,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (_lastUpdated != '--:--:--')
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          color: Colors.white54, size: 12),
                      const SizedBox(width: 4),
                      Text(
                        _lastUpdated,
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 11),
                      ),
                    ],
                  ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    _socket?.close();
                    _connect();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white12,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.refresh,
                        color: Colors.white, size: 16),
                  ),
                ),
              ],
            ),
          ),

          // ── MAP ──────────────────────────────────────────────
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: latlong2.LatLng(_lat, _lng),
                initialZoom: 13,
                minZoom: 3,
                maxZoom: 18,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.app',
                  maxZoom: 19,
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: latlong2.LatLng(_lat, _lng),
                      width: 50,
                      height: 50,
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.red,
                        size: 50,
                      ),
                    ),
                  ],
                ),
                RichAttributionWidget(
                  attributions: [
                    TextSourceAttribution('OpenStreetMap contributors'),
                  ],
                ),
              ],
            ),
          ),

          // ── BOTTOM INFO PANEL ────────────────────────────────
          Container(
            color: const Color(0xFFF5F6FA),
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    _infoCard(
                      icon: Icons.south,
                      label: 'LATITUDE',
                      value: _lat.toStringAsFixed(6),
                      iconColor: const Color(0xFF4361EE),
                    ),
                    const SizedBox(width: 10),
                    _infoCard(
                      icon: Icons.east,
                      label: 'LONGITUDE',
                      value: _lng.toStringAsFixed(6),
                      iconColor: const Color(0xFF4361EE),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _infoCard(
                      icon: Icons.cloud_outlined,
                      label: 'BROKER',
                      value: 'broker.hivemq.com',
                      iconColor: const Color(0xFFFF6B6B),
                    ),
                    const SizedBox(width: 10),
                    _infoCard(
                      icon: Icons.tag,
                      label: 'TOPIC',
                      value: _topic,
                      iconColor: const Color(0xFF06D6A0),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
