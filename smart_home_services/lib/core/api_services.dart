// core/api_services.dart


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final String baseUrl = "http://10.0.2.2:3000";
  String? token;

  void setToken(String t) {
    token = t;
  }

  Map<String, String> _headers() {
    return {
      "Content-Type": "application/json",
      if (token != null) "Authorization": "Bearer $token",
    };
  }

  // -------------------------------------------------------
  // SAFE JSON PARSE
  // -------------------------------------------------------
  dynamic _safeJson(String body) {
    if (body.isEmpty) return {};
    try {
      return jsonDecode(body);
    } catch (_) {
      return {}; // إذا مو JSON
    }
  }

  // ---------------------- GET ----------------------
  Future<dynamic> get(String endpoint) async {
    final res = await http.get(
      Uri.parse(baseUrl + endpoint),
      headers: _headers(),
    );

    final data = _safeJson(res.body);

    if (res.statusCode == 200) return data;

    throw Exception(data["message"] ?? "Unknown Error");
  }

  // ---------------------- POST ----------------------
  Future<dynamic> post(String endpoint, Map<String, dynamic>? body) async {
    final res = await http.post(
      Uri.parse(baseUrl + endpoint),
      headers: _headers(),
      body: body != null ? jsonEncode(body) : null,
    );

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) return data;

    throw Exception(data["message"] ?? "Unknown Error");
  }

  // ---------------------- PUT ----------------------
  Future<dynamic> put(String endpoint, Map<String, dynamic> body) async {
    final res = await http.put(
      Uri.parse(baseUrl + endpoint),
      headers: _headers(),
      body: jsonEncode(body),
    );

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) return data;

    throw Exception(data["message"] ?? "Unknown Error");
  }

  // ---------------------- PATCH ----------------------
  Future<dynamic> patch(String endpoint, [Map<String, dynamic>? body]) async {
    final res = await http.patch(
      Uri.parse(baseUrl + endpoint),
      headers: _headers(),
      body: body != null ? jsonEncode(body) : null,
    );

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) return data;

    throw Exception(data["message"] ?? "Unknown Error");
  }

  // ---------------------- DELETE ----------------------
  Future<dynamic> delete(String endpoint) async {
    final res = await http.delete(
      Uri.parse(baseUrl + endpoint),
      headers: _headers(),
    );

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) return data;

    throw Exception(data["message"] ?? "Unknown Error");

  }
  Future<void> loadTokenFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString("token");

    if (savedToken != null && savedToken.isNotEmpty) {
      token = savedToken;
    }
  }
}

