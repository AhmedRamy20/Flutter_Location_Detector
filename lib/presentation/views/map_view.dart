import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location_detector_app/buiseness%20logic/cubit/phone/auth_cubit.dart';
import 'package:location_detector_app/constants/strings/strings.dart';
import 'package:location_detector_app/helpers/location_helper.dart';
import 'dart:developer' as devtool show log;

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  static Position? position;
  final Completer<GoogleMapController> _mapController = Completer();
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  // determine the current position and put it on our local position to give to the camera

  // thats the camera position when gets the positon of the location

  Future<void> determineCurrentLocationPosition() async {
    position = await LocationHelper.determineLocation().whenComplete(() {
      setState(() {});
    });
  }

  static final CameraPosition cameraPosition = CameraPosition(
    bearing: 0,
    tilt: 0,
    zoom: 17,
    target: LatLng(position!.latitude, position!.longitude),
  );

  Future<void> _navigateToCurrentLocation() async {
    final GoogleMapController controller = await _mapController.future;

    controller.animateCamera(CameraUpdate.newCameraPosition(cameraPosition));
  }

  @override
  void initState() {
    super.initState();
    determineCurrentLocationPosition();
  }

  Widget buildMap() {
    return GoogleMap(
      mapType: MapType.normal,
      zoomControlsEnabled: false,
      myLocationButtonEnabled: false,
      myLocationEnabled: true,
      initialCameraPosition: cameraPosition,

      onMapCreated: (controller) {
        _mapController.complete(controller);
      },
    );
  }

  void _cancelSearch() {
    _searchController.clear();

    setState(() {
      _isSearching = false;
    });

    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AuthCubit authenticatedUser = AuthCubit();
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text("Menu")),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {
                authenticatedUser.logout();
                Navigator.pushReplacementNamed(context, loginView);
              },
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          position != null
              ? buildMap()
              : Center(
                  child: CircularProgressIndicator(color: Colors.blueAccent),
                ),

          //? search
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Row(
              children: [
                Builder(
                  builder: (context) {
                    return Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(12),
                      child: IconButton(
                        icon: const Icon(Icons.menu),
                        onPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                      ),
                    );
                  },
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(12),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: "Search location...",
                        prefixIcon: !_isSearching
                            ? const Icon(Icons.search)
                            : null,
                        suffixIcon: _isSearching
                            ? IconButton(
                                icon: const Icon(Icons.cancel),
                                onPressed: _cancelSearch,
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _isSearching = value.trim().isNotEmpty;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      floatingActionButton: Container(
        margin: EdgeInsets.fromLTRB(0, 8, 8, 30),
        child: FloatingActionButton(
          backgroundColor: Colors.blueAccent,
          onPressed: _navigateToCurrentLocation,
          child: Icon(Icons.place, color: Colors.white),
        ),
      ),
    );
  }
}
