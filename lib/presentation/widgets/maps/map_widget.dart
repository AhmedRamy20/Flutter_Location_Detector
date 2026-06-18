import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MapWidget extends StatelessWidget {
  final Position? position;
  final Completer<GoogleMapController> controller;

  const MapWidget({
    super.key,
    required this.position,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    if (position == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: LatLng(position!.latitude, position!.longitude),
        zoom: 17,
      ),
      myLocationEnabled: true,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      onMapCreated: (mapController) {
        controller.complete(mapController);
      },
    );
  }
}
