
import '../data/demo_parking_data.dart';
import '../models/parking_lot.dart';

class ParkingRepository {
  Future<List<ParkingLot>> getParkingLots() async {
    try {
      // Local demo data is used until a real backend is configured.
      await Future.delayed(const Duration(milliseconds: 500));

      return DemoParkingData.parkingLots;
    } catch (e) {
      throw Exception('Failed to load parking lots: $e');
    }
  }

  Future<ParkingLot?> getParkingById(String id) async {
    try {
      final parkingLots = await getParkingLots();

      for (final parkingLot in parkingLots) {
        if (parkingLot.id == id) {
          return parkingLot;
        }
      }

      return null;
    } catch (e) {
      throw Exception('Failed to load parking details: $e');
    }
  }
}
