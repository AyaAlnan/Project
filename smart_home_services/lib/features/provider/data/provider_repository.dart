// features/provider/data/provider_repository.dart


import 'package:flutter_application_1/core/api_services.dart';
import 'provider_model.dart';

class ProviderRepository {
  final ApiService api = ApiService();

  Future<ProviderModel> registerProvider(Map<String, dynamic> body) async {
    final res = await api.post("/api/providers/register", body);
    return ProviderModel.fromJson(res["provider"]);
  }
  Future<ProviderModel> getProviderById(String id) async {
    final res = await api.get("/api/providers/$id");
    return ProviderModel.fromJson(res);

    
  }

Future<ProviderModel> getMyProviderProfile() async {
  final res = await api.get("/api/providers/me");
  return ProviderModel.fromJson(res);
}


}
