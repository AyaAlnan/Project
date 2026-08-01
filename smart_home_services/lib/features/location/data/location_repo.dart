// features/location/data/location_repo.dart


import 'package:flutter_application_1/core/api_services.dart';
import 'package:flutter_application_1/features/location/models/location_model.dart';

class LocationRepository {
  final ApiService api = ApiService();

  Future<List<LocationModel>> getLocations() async {
    final response = await api.get("/api/locations");
    return (response as List).map((e) => LocationModel.fromJson(e)).toList();
  }

  Future<LocationModel> addLocation(Map<String, dynamic> body) async {
    final res = await api.post("/api/locations", body);
    return LocationModel.fromJson(res);
  }

  /// DELETE
  Future<void> deleteLocation(String id) async {
    await api.delete("/api/locations/$id");
  }

  /// UPDATE
  Future<LocationModel> updateLocation(String id, Map<String, dynamic> body) async {
    final res = await api.put("/api/locations/$id", body);
    return LocationModel.fromJson(res);
  }

  /// SET DEFAULT
  Future<LocationModel> setDefault(String id) async {
    final res = await api.patch("/api/locations/$id/default");
    return LocationModel.fromJson(res);
  }
}
