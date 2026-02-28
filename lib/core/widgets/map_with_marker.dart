import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:iconsax/iconsax.dart';

/// Interactive map widget with center location marker
class MapWithMarker extends StatelessWidget {
  final MapController? mapController;
  final ll.LatLng initialPosition;
  final double initialZoom;
  final Function(MapCamera, bool)? onPositionChanged;

  const MapWithMarker({
    super.key,
    this.mapController,
    required this.initialPosition,
    this.initialZoom = 13.0,
    this.onPositionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        FlutterMap(
          mapController: mapController,
          options: MapOptions(
            initialCenter: initialPosition,
            initialZoom: initialZoom,
            onPositionChanged: onPositionChanged,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.multivendorsapp',
            ),
          ],
        ),

        // Harita merkezinde konum ikonu
        Center(
          child: Icon(
            Iconsax.location_tick5,
            color: AppColors.primary,
            size: 40,
          ),
        ),
      ],
    );
  }
}
