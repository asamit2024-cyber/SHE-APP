import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../services/app_controller.dart';

class LiveLocationScreen extends StatefulWidget {
  const LiveLocationScreen({super.key, required this.controller});

  final AppController controller;

  @override
  State<LiveLocationScreen> createState() => _LiveLocationScreenState();
}

class _LiveLocationScreenState extends State<LiveLocationScreen> {
  static const _fallback = LatLng(37.7749, -122.4194);

  @override
  void initState() {
    super.initState();
    widget.controller.refreshLocationOnly();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final pos = widget.controller.latestPosition;
        final target = pos == null ? _fallback : LatLng(pos.latitude, pos.longitude);

        return Scaffold(
          appBar: AppBar(title: const Text('Live Location')),
          body: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(target: target, zoom: 15),
                    markers: {
                      Marker(
                        markerId: const MarkerId('current'),
                        position: target,
                        infoWindow: const InfoWindow(title: 'Current Position'),
                      ),
                    },
                    myLocationEnabled: true,
                    myLocationButtonEnabled: true,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(widget.controller.latestMapsLink.isEmpty ? 'Fetching location...' : widget.controller.latestMapsLink),
              ),
            ],
          ),
        );
      },
    );
  }
}
