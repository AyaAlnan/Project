// features/auth/logic/auth_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/api_services.dart';
import '../data/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repo;

  AuthCubit(this.repo) : super(AuthInitial());

  // ---------------- LOGIN ----------------
  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    try {
      final res = await repo.login(email, password);
      final user = res["user"];
      final token = res["token"];

      // ✅ ثبّت التوكن بالـ ApiService
      ApiService().setToken(token);

      // ✅ خزّن كل معلومات الدخول
      await _saveUserData(
        token: token,
        role: user["role"],
        userId: user["id"],
        email: user["email"],
        firstName: user["firstName"],
        lastName: user["lastName"],
      );

      emit(
        AuthSuccess(
          token: token,
          role: user["role"],
          userId: user["id"],
          email: user["email"],
          firstName: user["firstName"],
          lastName: user["lastName"],
        ),
      );
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // ---------------- REGISTER (USER فقط) ----------------
  Future<void> register(Map<String, dynamic> body) async {
    emit(AuthLoading());

    try {
      await repo.register(body);
      emit(AuthInitial()); // بس نجاح بدون Login
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // ---------------- SAVE USER DATA ----------------
  Future<void> _saveUserData({
    required String token,
    required String role,
    required String userId,
    required String email,
    required String firstName,
    required String lastName,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("token", token);
    await prefs.setString("role", role);
    await prefs.setString("userId", userId);
    await prefs.setString("email", email);
    await prefs.setString("firstName", firstName);
    await prefs.setString("lastName", lastName);
  }
}
