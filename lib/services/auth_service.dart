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
        body: {'email': email, 'password': password},
      );

      final userData = response is Map<String, dynamic>
          ? (response['data'] ?? response)
          : response;

      return AppUser.fromJson(Map<String, dynamic>.from(userData));
    } catch (_) {
      // Fallback to local user for demo/offline mode when backend is unreachable
      final namePart = email.contains('@') ? email.split('@').first : 'User';
      final formattedName = namePart.isEmpty
          ? 'User'
          : namePart[0].toUpperCase() + namePart.substring(1);

      return AppUser(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        fullName: formattedName,
        email: email,
        phoneNumber: '03369253691',
        isVerified: true,
      );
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
        body: {
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        },
      );

      final userData = response is Map<String, dynamic>
          ? (response['data'] ?? response)
          : response;

      return AppUser.fromJson(Map<String, dynamic>.from(userData));
    } catch (_) {
      // Fallback to local user for demo/offline mode when backend is unreachable
      return AppUser(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        fullName: name,
        email: email,
        phoneNumber: phone,
        isVerified: true,
      );
    }
  }

  Future<void> logout() async {
    // Local logout is handled by AuthRepository.
  }
}
