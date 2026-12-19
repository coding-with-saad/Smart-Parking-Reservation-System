
import 'package:flutter/foundation.dart';

import '../models/parking_lot.dart';
import '../repositories/parking_repository.dart';

class ParkingProvider extends ChangeNotifier {
  final ParkingRepository _repository = ParkingRepository();

  List<ParkingLot> _parkingLots = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ParkingLot> get parkingLots => List.unmodifiable(_parkingLots);

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  List<ParkingLot> get availableParkingLots =>
      _parkingLots.where((lot) => lot.hasAvailableSlots).toList();

  Future<void> loadParkingLots() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _parkingLots = await _repository.getParkingLocations();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadNearbyParking({
    required double latitude,
    required double longitude,
    double maxDistanceKm = 20,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _parkingLots = await _repository.getNearbyParking(
        latitude: latitude,
        longitude: longitude,
        maxDistanceKm: maxDistanceKm,
      );
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  ParkingLot? getParkingById(String id) {
    try {
      return _parkingLots.firstWhere((lot) => lot.id == id);
    } catch (_) {
      return null;
    }
  }
}
