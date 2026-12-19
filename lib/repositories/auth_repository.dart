
import '../core/services/storage_service.dart';
import '../models/app_user.dart';
import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _authService = AuthService();

  Future<AppUser?> getCurrentUser() async {
    try {
      final userData = await StorageService.getUser();

      if (userData == null) {
        return null;
      }

      return AppUser.fromJson(userData);
    } catch (e) {
      throw Exception('Failed to load user: $e');
    }
  }

  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _authService.login(
        email: email,
        password: password,
      );

      await StorageService.saveUser(user.toJson());

      return user;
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
      final user = await _authService.signup(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );

      await StorageService.saveUser(user.toJson());

      return user;
    } catch (e) {
      throw Exception('Signup failed: $e');
    }
  }

  Future<void> logout() async {
    try {
      await _authService.logout();
      await StorageService.clearUser();
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }
}
