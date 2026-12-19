
import '../core/constants/api_constants.dart';
import '../core/services/api_client.dart';
import '../models/parking_lot.dart';
import '../models/parking_slot.dart';

class ParkingApiService {
  ParkingApiService._();

  // Fetch all parking locations
  static Future<List<ParkingLot>> getParkingLocations() async {
    final response = await ApiClient.get(
      ApiConstants.parkingLocations,
    );

    final List<dynamic> data;

    if (response is List) {
      data = response;
    } else if (response is Map && response['data'] is List) {
      data = response['data'] as List;
    } else {
      throw Exception('Invalid parking locations response.');
    }

    return data
        .whereType<Map>()
        .map(
          (item) => ParkingLot.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }

  // Fetch details of a specific parking location
  static Future<ParkingLot> getParkingDetails(
    String parkingId,
  ) async {
    final response = await ApiClient.get(
      '${ApiConstants.parkingDetails}/$parkingId',
    );

    final dynamic data =
        response is Map && response.containsKey('data')
            ? response['data']
            : response;

    if (data is! Map) {
      throw Exception('Invalid parking details response.');
    }

    return ParkingLot.fromJson(
      Map<String, dynamic>.from(data),
    );
  }

  // Fetch parking slots for a specific parking location
  static Future<List<ParkingSlot>> getParkingSlots(
    String parkingId,
  ) async {
    final response = await ApiClient.get(
      '${ApiConstants.parkingLocations}/$parkingId/slots',
    );

    final List<dynamic> data;

    if (response is List) {
      data = response;
    } else if (response is Map && response['data'] is List) {
      data = response['data'] as List;
    } else {
      throw Exception('Invalid parking slots response.');
    }

    return data
        .whereType<Map>()
        .map(
          (item) => ParkingSlot.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }
}
