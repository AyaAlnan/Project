// features/auth/data/auth_repository.dart

import '../../../core/api_services.dart';

class AuthRepository {
  final ApiService api = ApiService();

  Future<Map<String, dynamic>> login(String email, String password) async {
    return await api.post("/auth/login", {
      "email": email,
      "password": password,
    });
  }

  Future<void> register(Map<String, dynamic> body) async {
    await api.post("/auth/register", body);
  }
}
