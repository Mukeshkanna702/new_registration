import 'package:new_registration/features/auth/data/user_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_registration/features/auth/infrastructure/auth_service.dart';

class AuthNotifier extends StateNotifier<User?> {
  final AuthService _authService;

  AuthNotifier(this._authService) : super(null);

  Future<String?> signup({
    required String firstName,
    required String lastName,
    required int age,
    required int mobileNumber,
    required String username,
    required String password,
  }) async {
    final userData = await _authService.signup(
      firstName: firstName,
      lastName: lastName,
      age: age,
      mobileNumber: mobileNumber,
      username: username,
      password: password,
    );

    if (userData != null) {
      state = User.fromJson(userData);
      return null;
    }
    return 'Failed to create account';
  }

  Future<String?> login(String mobileNumber, String password) async {
    final userData = await _authService.login(mobileNumber, password);
    if (userData != null) {
      state = User.fromJson(userData);
      return null;
    }
    return 'Invalid credentials';
  }

  void logout() {
    state = null;
  }
}
