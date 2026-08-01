// features/requests/data/request_repo.dart


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/request_model.dart';

class RequestRepository {
  final String baseUrl = "http://10.0.2.2:3000";

  Future<String?> _token() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  /// إنشاء طلب
  Future<bool> createRequest(Map<String, dynamic> body) async {
    final token = await _token();
    final url = Uri.parse("$baseUrl/api/requests");

    final res = await http.post(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    return res.statusCode == 201;
  }

  /// جميع طلبات المستخدم
  Future<List<RequestModel>> getMyRequests() async {
    final token = await _token();
    final url = Uri.parse("$baseUrl/api/requests/my");

    final res = await http.get(url, headers: {
      "Authorization": "Bearer $token",
    });

    if (res.statusCode == 200) {
      final list = jsonDecode(res.body) as List;
      return list.map((e) => RequestModel.fromJson(e)).toList();
    }

    return [];
  }

  /// إلغاء طلب
  Future<bool> cancelRequest(String id) async {
    final token = await _token();
    final url = Uri.parse("$baseUrl/api/requests/$id/status");

    final res = await http.patch(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"status": "CANCELED"}),
    );

    return res.statusCode == 200;
  }

  /// طلبات بانتظار موافقة الدفع
  Future<List<RequestModel>> getPendingApprovals() async {
    final token = await _token();
    final url = Uri.parse("$baseUrl/api/requests/my/pending-approvals");

    final res = await http.get(url, headers: {
      "Authorization": "Bearer $token",
    });

    if (res.statusCode == 200) {
      final list = jsonDecode(res.body) as List;
      return list.map((e) => RequestModel.fromJson(e)).toList();
    }

    return [];
  }

  /// تأكيد الدفع
  Future<bool> approveRequest(String id) async {
    final token = await _token();
    final url = Uri.parse("$baseUrl/api/requests/$id/accept");

    final res = await http.patch(url, headers: {
      "Authorization": "Bearer $token",
    });

    return res.statusCode == 200;
  }

  /// ⭐ إرسال تقييم
  Future<bool> submitRating({
    required String requestId,
    required int score,
    required String comment,
  }) async {
    final token = await _token();
    final url = Uri.parse("$baseUrl/api/ratings");

    final res = await http.post(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "serviceRequestId": requestId,
        "score": score,
        "comment": comment,
      }),
    );

    return res.statusCode == 201;
  }
}
