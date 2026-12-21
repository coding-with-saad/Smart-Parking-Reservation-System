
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
      .where((b) => b.status == BookingStatus.upcoming)
      .toList();

  List<Booking> get activeBookings => _bookings
      .where((b) => b.status == BookingStatus.active)
      .toList();

  List<Booking> get completedBookings => _bookings
      .where((b) => b.status == BookingStatus.completed)
      .toList();

  List<Booking> get cancelledBookings => _bookings
      .where((b) => b.status == BookingStatus.cancelled)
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

  bool _isSameDate(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  bool _hasTimeConflict(Booking newBooking) {
    return _bookings.any((existing) {
      if (existing.id == newBooking.id) return false;

      if (existing.parkingLotId != newBooking.parkingLotId ||
          existing.slotId != newBooking.slotId) {
        return false;
      }

      if (!_isSameDate(existing.bookingDate, newBooking.bookingDate)) {
        return false;
      }

      if (existing.status == BookingStatus.cancelled ||
          existing.status == BookingStatus.completed) {
        return false;
      }

      // Two bookings conflict when their time ranges overlap.
      return newBooking.startTime.isBefore(existing.endTime) &&
          newBooking.endTime.isAfter(existing.startTime);
    });
  }

  Future<bool> addBooking(Booking booking) async {
    try {
      _errorMessage = null;

      if (!booking.endTime.isAfter(booking.startTime)) {
        throw Exception('End time must be later than start time.');
      }

      // Refresh saved bookings before checking availability.
      _bookings = await _repository.getBookings();

      if (_hasTimeConflict(booking)) {
        throw Exception(
          'This parking slot is already booked for the selected time.',
        );
      }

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
