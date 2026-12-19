
import '../core/services/storage_service.dart';
import '../models/booking.dart';

class BookingRepository {
  /// Get all locally saved bookings.
  Future<List<Booking>> getBookings() async {
    try {
      final bookingsJson = await StorageService.getBookings();

      return bookingsJson
          .map((booking) => Booking.fromJson(booking))
          .toList();
    } catch (e) {
      throw Exception('Failed to load bookings: $e');
    }
  }

  /// Save a booking locally.
  Future<void> saveBooking(Booking booking) async {
    try {
      final bookings = await getBookings();

      bookings.removeWhere((item) => item.id == booking.id);
      bookings.add(booking);

      await StorageService.saveBookings(
        bookings.map((item) => item.toJson()).toList(),
      );
    } catch (e) {
      throw Exception('Failed to save booking: $e');
    }
  }

  /// Cancel a booking locally.
  Future<void> cancelBooking(String bookingId) async {
    try {
      final bookings = await getBookings();

      final index = bookings.indexWhere(
        (booking) => booking.id == bookingId,
      );

      if (index == -1) {
        throw Exception('Booking not found');
      }

      final updatedBooking = bookings[index].copyWith(
        status: BookingStatus.cancelled,
      );

      bookings[index] = updatedBooking;

      await StorageService.saveBookings(
        bookings.map((booking) => booking.toJson()).toList(),
      );
    } catch (e) {
      throw Exception('Failed to cancel booking: $e');
    }
  }
}
