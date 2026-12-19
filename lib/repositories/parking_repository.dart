
import 'dart:math';

import '../models/parking_lot.dart';
import '../models/parking_slot.dart';
import '../services/parking_api_service.dart';

class ParkingRepository {
  // Fetch all parking locations
  Future<List<ParkingLot>> getParkingLocations() async {
    return await ParkingApiService.getParkingLocations();
  }

  // Fetch a specific parking location
  Future<ParkingLot> getParkingDetails(String parkingId) async {
    return await ParkingApiService.getParkingDetails(parkingId);
  }

  // Fetch slots of a parking location
  Future<List<ParkingSlot>> getParkingSlots(String parkingId) async {
    return await ParkingApiService.getParkingSlots(parkingId);
  }

  // Find nearby parking locations
  Future<List<ParkingLot>> getNearbyParking({
    required double latitude,
    required double longitude,
    double maxDistanceKm = 20,
  }) async {
    final parkingLots = await getParkingLocations();

    final nearbyLots = parkingLots.where((parking) {
      final distance = _calculateDistance(
        latitude,
        longitude,
        parking.latitude,
        parking.longitude,
      );

      return distance <= maxDistanceKm;
    }).toList();

    nearbyLots.sort((a, b) {
      final distanceA = _calculateDistance(
        latitude,
        longitude,
        a.latitude,
        a.longitude,
      );

      final distanceB = _calculateDistance(
        latitude,
        longitude,
        b.latitude,
        b.longitude,
      );

      return distanceA.compareTo(distanceB);
    });

    return nearbyLots;
  }

  // Calculate distance using Haversine formula
  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadius = 6371.0;

    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);

    final a = (sin(dLat / 2) * sin(dLat / 2)) +
        cos(_toRadians(lat1)) *
            cos(_toRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  double _toRadians(double degrees) => degrees * pi / 180;
}
