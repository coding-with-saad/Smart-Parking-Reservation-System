
class ApiConstants {
  ApiConstants._();

  // Base API URL
  // Replace this when your backend API is ready.
  static const String baseUrl = 'https://api.example.com';

  // API endpoints
  static const String parkingLocations = '/api/parking';
  static const String parkingDetails = '/api/parking';
  static const String parkingAvailability = '/api/parking/availability';

  static const String bookings = '/api/bookings';
  static const String createBooking = '/api/bookings';
  static const String cancelBooking = '/api/bookings/cancel';

  static const String login = '/api/auth/login';
  static const String signup = '/api/auth/signup';
  static const String userProfile = '/api/auth/profile';

  // Request configuration
  static const Duration connectionTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // API headers
  static const String contentType = 'application/json';
  static const String accept = 'application/json';
}
