import 'package:flutter/foundation.dart';

import '../models/parking_lot.dart';
import '../repositories/parking_repository.dart';

class ParkingProvider extends ChangeNotifier {
  final ParkingRepository _repository = ParkingRepository();

  List<ParkingLot> _parkingLots = [];
  bool _isLoading = false;
  String? _errorMessage;

  String _selectedVehicleType = 'Car';

  static const List<String> supportedVehicleTypes = [
    'Car',
    'Bike',
    'Truck',
    'Rickshaw',
    'Other',
  ];

  List<ParkingLot> get parkingLots => List.unmodifiable(_parkingLots);

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  String get selectedVehicleType => _selectedVehicleType;

  void setSelectedVehicleType(String type) {
    if (_selectedVehicleType != type) {
      _selectedVehicleType = type;
      notifyListeners();
    }
  }

  /// Returns parking locations that are eligible for the selected vehicle type.
  List<ParkingLot> get eligibleParkingLots => _parkingLots
      .where((lot) => lot.isVehicleTypeAllowed(_selectedVehicleType))
      .toList();

  /// Returns parking locations that have available slots AND are eligible for the selected vehicle type.
  List<ParkingLot> get availableParkingLots => _parkingLots
      .where(
        (lot) =>
            lot.hasAvailableSlots &&
            lot.isVehicleTypeAllowed(_selectedVehicleType),
      )
      .toList();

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
