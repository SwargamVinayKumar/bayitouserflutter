import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../utils/custom_color.dart';
import '../utils/ConfigKeys.dart';

class GoogleMapTestPage extends StatefulWidget {
  const GoogleMapTestPage({super.key});

  @override
  State<GoogleMapTestPage> createState() => _GoogleMapTestPageState();
}

class _GoogleMapTestPageState extends State<GoogleMapTestPage> {
  // Default initial position (e.g., Bangalore)
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(12.9716, 77.5946),
    zoom: 14.0,
  );

  final Set<Marker> _markers = {
    const Marker(
      markerId: MarkerId('test_marker'),
      position: LatLng(12.9716, 77.5946),
      infoWindow: InfoWindow(
        title: 'Test Location',
        snippet: 'If you see this map, your Google Maps API key is working!',
      ),
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Google Maps Test",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        backgroundColor: CustomColors.secondary,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: _initialPosition,
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: true,
          ),
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: Colors.green),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "API Key: ${ConfigKeys.googleMapKey.substring(0, 10)}...",
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
