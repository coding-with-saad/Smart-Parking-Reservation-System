import 'dart:math';

import '../data/demo_parking_data.dart';
import '../models/parking_lot.dart';
import '../models/parking_slot.dart';
import '../services/parking_api_service.dart';

class ParkingRepository {
  Future<List<ParkingLot>> getParkingLocations() async {
    try {
      return await ParkingApiService.getParkingLocations();
    } catch (_) {
      return List<ParkingLot>.from(DemoParkingData.parkingLots);
    }
  }

  Future<ParkingLot> getParkingDetails(String parkingId) async {
    try {
      return await ParkingApiService.getParkingDetails(parkingId);
    } catch (_) {
      for (final lot in DemoParkingData.parkingLots) {
        if (lot.id == parkingId) return lot;
      }
      throw Exception('Parking location not found.');
    }
  }

  Future<List<ParkingSlot>> getParkingSlots(String parkingId) async {
    try {
      return await ParkingApiService.getParkingSlots(parkingId);
    } catch (_) {
      ParkingLot? foundLot;

      for (final lot in DemoParkingData.parkingLots) {
        if (lot.id == parkingId) {
          foundLot = lot;
          break;
        }
      }

      final lot = foundLot;

      if (lot == null) {
        throw Exception('Parking location not found.');
      }

      return List.generate(lot.totalSlots, (index) {
        return ParkingSlot(
          id: '${lot.id}-slot-${index + 1}',
          parkingLotId: lot.id,
          slotNumber: 'A${index + 1}',
          status: index < lot.availableSlots
              ? ParkingSlotStatus.available
              : ParkingSlotStatus.occupied,
          hourlyRate: lot.hourlyRate,
        );
      });
    }
  }

  Future<List<ParkingLot>> getNearbyParking({
    required double latitude,
    required double longitude,
    double maxDistanceKm = 20,
  }) async {
    final lots = await getParkingLocations();

    final nearby = lots.where((lot) {
      return _calculateDistance(
            latitude,
            longitude,
            lot.latitude,
            lot.longitude,
          ) <=
          maxDistanceKm;
    }).toList();

    nearby.sort((a, b) {
      return _calculateDistance(
        latitude,
        longitude,
        a.latitude,
        a.longitude,
      ).compareTo(
        _calculateDistance(latitude, longitude, b.latitude, b.longitude),
      );
    });

    return nearby;
  }

  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadius = 6371.0;

    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);

    final a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(lat1)) *
            cos(_toRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    return earthRadius * 2 * atan2(sqrt(a), sqrt(1 - a));
  }

  double _toRadians(double degrees) => degrees * pi / 180;
}
