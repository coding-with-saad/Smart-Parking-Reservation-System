
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  StorageService._();

  static const String _bookingsKey = 'smartpark_bookings';
  static const String _userKey = 'smartpark_user';
  static const String _onboardingKey = 'smartpark_onboarding_completed';

  // Save bookings
  static Future<void> saveBookings(
    List<Map<String, dynamic>> bookings,
  ) async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.setString(
      _bookingsKey,
      jsonEncode(bookings),
    );
  }

  // Get saved bookings
  static Future<List<Map<String, dynamic>>> getBookings() async {
    final preferences = await SharedPreferences.getInstance();

    final storedData = preferences.getString(_bookingsKey);

    if (storedData == null || storedData.isEmpty) {
      return [];
    }

    try {
      final decodedData = jsonDecode(storedData);

      if (decodedData is! List) {
        return [];
      }

      return decodedData
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    } catch (_) {
      return [];
    }
  }

  // Save user profile
  static Future<void> saveUser(Map<String, dynamic> user) async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.setString(
      _userKey,
      jsonEncode(user),
    );
  }

  // Get saved user profile
  static Future<Map<String, dynamic>?> getUser() async {
    final preferences = await SharedPreferences.getInstance();

    final storedData = preferences.getString(_userKey);

    if (storedData == null || storedData.isEmpty) {
      return null;
    }

    try {
      final decodedData = jsonDecode(storedData);

      if (decodedData is Map) {
        return Map<String, dynamic>.from(decodedData);
      }

      return null;
    } catch (_) {
      return null;
    }
  }

  // Remove saved user profile
  static Future<void> clearUser() async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.remove(_userKey);
  }

  // Onboarding status
  static Future<void> setOnboardingCompleted(bool value) async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.setBool(_onboardingKey, value);
  }

  static Future<bool> isOnboardingCompleted() async {
    final preferences = await SharedPreferences.getInstance();

    return preferences.getBool(_onboardingKey) ?? false;
  }

  // Clear all SmartPark local data
  static Future<void> clearAll() async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.remove(_bookingsKey);
    await preferences.remove(_userKey);
    await preferences.remove(_onboardingKey);
  }
}
