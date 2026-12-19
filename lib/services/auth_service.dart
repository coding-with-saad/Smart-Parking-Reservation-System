
import '../core/constants/api_constants.dart';
import '../core/services/api_client.dart';
import '../models/app_user.dart';

class AuthService {
  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await ApiClient.post(
        ApiConstants.login,
        {
          'email': email,
          'password': password,
        },
      );

      final userData = response is Map<String, dynamic>
          ? (response['data'] ?? response)
          : response;

      return AppUser.fromJson(
        Map<String, dynamic>.from(userData),
      );
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<AppUser> signup({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final response = await ApiClient.post(
        ApiConstants.signup,
        {
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        },
      );

      final userData = response is Map<String, dynamic>
          ? (response['data'] ?? response)
          : response;

      return AppUser.fromJson(
        Map<String, dynamic>.from(userData),
      );
    } catch (e) {
      throw Exception('Signup failed: $e');
    }
  }

  Future<void> logout() async {
    // Local logout is handled by AuthRepository.
    // A backend logout endpoint can be added when available.
  }
}
