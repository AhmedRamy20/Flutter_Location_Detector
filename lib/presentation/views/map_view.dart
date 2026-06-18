import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location_detector_app/helpers/location_helper.dart';
import 'package:location_detector_app/constants/strings/strings.dart';
import 'package:location_detector_app/buiseness logic/cubit/phone/auth_cubit.dart';
import 'package:location_detector_app/presentation/widgets/maps/drawer_widget.dart';
import 'package:location_detector_app/presentation/widgets/maps/map_widget.dart';
import 'package:location_detector_app/presentation/widgets/maps/search_bar_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  Position? position;

  final Completer<GoogleMapController> mapController = Completer();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final TextEditingController searchController = TextEditingController();
  bool isSearching = false;

  Future<void> _getLocation() async {
    position = await LocationHelper.determineLocation();
    setState(() {});
  }

  void _cancelSearch() {
    searchController.clear();
    setState(() => isSearching = false);
    FocusScope.of(context).unfocus();
  }

  void _onSearchChanged(String value) {
    setState(() {
      isSearching = value.trim().isNotEmpty;
    });
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _goToCurrentLocation() async {
    position = await LocationHelper.determineLocation();
    setState(() {});

    final GoogleMapController controller = await mapController.future;

    controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(position!.latitude, position!.longitude),
          zoom: 17,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthCubit();

    return Scaffold(
      key: scaffoldKey,

      drawer: DrawerWidget(
        onHistory: () {},
        onLogout: () {
          auth.logout();
          Navigator.pushReplacementNamed(context, loginView);
        },

        onLinkedIn: () => _launch(linkedIn),
        onGitHub: () => _launch(github),
      ),

      body: Stack(
        children: [
          MapWidget(position: position, controller: mapController),

          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: SearchBarWidget(
              controller: searchController,
              isSearching: isSearching,
              onChanged: _onSearchChanged,
              onCancel: _cancelSearch,
              onMenuPressed: () {
                scaffoldKey.currentState?.openDrawer();
              },
            ),
          ),
        ],
      ),

      floatingActionButton: Container(
        margin: const EdgeInsets.fromLTRB(0, 8, 8, 30),
        child: FloatingActionButton(
          backgroundColor: Colors.blueAccent,
          onPressed: _goToCurrentLocation,
          child: const Icon(Icons.place, color: Colors.white),
        ),
      ),
    );
  }
}
