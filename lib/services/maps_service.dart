
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/parking_lot.dart';
import '../core/services/location_service.dart';

class MapsService {
  /// Get the user's current location.
  Future<Position?> getCurrentLocation() async {
    return LocationService.getCurrentLocation();
  }

  /// Calculate distance between user and parking location.
  double calculateDistance({
    required double userLatitude,
    required double userLongitude,
    required double parkingLatitude,
    required double parkingLongitude,
  }) {
    return LocationService.calculateDistance(
      userLatitude,
      userLongitude,
      parkingLatitude,
      parkingLongitude,
    );
  }

  /// Open parking location in Google Maps.
  Future<bool> openParkingLocation(ParkingLot parkingLot) async {
    final latitude = parkingLot.latitude;
    final longitude = parkingLot.longitude;

    final Uri googleMapsUrl = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
    );

    try {
      return await launchUrl(
        googleMapsUrl,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      throw Exception('Could not open Google Maps: $e');
    }
  }

  /// Open directions from current location to parking location.
  Future<bool> openDirections(ParkingLot parkingLot) async {
    final latitude = parkingLot.latitude;
    final longitude = parkingLot.longitude;

    final Uri directionsUrl = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude&travelmode=driving',
    );

    try {
      return await launchUrl(
        directionsUrl,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      throw Exception('Could not open directions: $e');
    }
  }
}
