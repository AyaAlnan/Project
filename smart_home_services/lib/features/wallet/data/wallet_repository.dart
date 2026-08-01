// features/wallet/data/wallet_repository.dart
// import 'package:flutter_application_1/core/api_services.dart';

// class WalletRepository {
//   final ApiService api = ApiService();

//   Future<Map<String, dynamic>> getWallet() async {
//     final res = await api.get("/api/wallet");
//     return res;
//   }
// }
import 'package:flutter_application_1/core/api_services.dart';

class WalletRepository {
  final ApiService api = ApiService();

  Future<Map<String, dynamic>> getWallet() async {
    final res = await api.get("/api/wallet");
    return res;
  }
}
