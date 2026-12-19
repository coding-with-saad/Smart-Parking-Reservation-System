
import 'package:flutter/foundation.dart';

import '../models/booking.dart';
import '../repositories/booking_repository.dart';

class BookingProvider extends ChangeNotifier {
  final BookingRepository _repository = BookingRepository();

  List<Booking> _bookings = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Booking> get bookings => List.unmodifiable(_bookings);

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  List<Booking> get upcomingBookings => _bookings
      .where((booking) => booking.status == BookingStatus.upcoming)
      .toList();

  List<Booking> get activeBookings => _bookings
      .where((booking) => booking.status == BookingStatus.active)
      .toList();

  List<Booking> get completedBookings => _bookings
      .where((booking) => booking.status == BookingStatus.completed)
      .toList();

  Future<void> loadBookings() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _bookings = await _repository.getBookings();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addBooking(Booking booking) async {
    try {
      _errorMessage = null;

      await _repository.saveBooking(booking);

      _bookings = await _repository.getBookings();
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();

      return false;
    }
  }

  Future<bool> cancelBooking(String bookingId) async {
    try {
      _errorMessage = null;

      await _repository.cancelBooking(bookingId);

      _bookings = await _repository.getBookings();
      notifyListeners();

      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();

      return false;
    }
  }
}
