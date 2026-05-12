import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as ll;

class MqttMapWidget extends StatefulWidget {
  final double? width;
  final double? height;
  final ll.LatLng? location;
  final Function(ll.LatLng)? onTap;

  const MqttMapWidget({
    super.key,
    this.width,
    this.height,
    this.location,
    this.onTap,
  });

  @override
  State<MqttMapWidget> createState() => _MqttMapWidgetState();
}

class _MqttMapWidgetState extends State<MqttMapWidget> {
  late ll.LatLng _center;

  @override
  void initState() {
    super.initState();
    _center = widget.location ?? const ll.LatLng(36.8064948, 10.1797772);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: FlutterMap(
        options: MapOptions(
          initialCenter: _center,
          initialZoom: 14.0,
          onTap: (tapPosition, point) {
            setState(() => _center = point);
            widget.onTap?.call(point);
          },
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.mycompany.pawtech1',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: _center,
                child: const Icon(
                  Icons.location_on,
                  color: Color(0xFFFF6B35),
                  size: 40,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
