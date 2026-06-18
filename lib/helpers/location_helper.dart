import 'package:geolocator/geolocator.dart';

class LocationHelper {
  // determine the user location

  static Future<Position> determineLocation() async {
    bool isLocationEnabled = await Geolocator.isLocationServiceEnabled();

    if (!isLocationEnabled) {
      // if isLocation not true will ask him to open location
      await Geolocator.requestPermission();
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
    );
  }
}
