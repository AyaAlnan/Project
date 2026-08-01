// features/home/data/home_repo.dart

import 'package:flutter_application_1/core/api_services.dart';
import 'package:flutter_application_1/features/categories/data/category_model.dart';

import '../models/ProviderDetailsModel.dart';

class HomeRepository {
  final ApiService api = ApiService();

  /// 🔹 Get ALL categories
  Future<List<CategoryModel>> getCategories() async {
    final res = await api.get("/api/categories");
    return (res as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  /// 🔹 Get ALL providers
  Future<List<ProviderDetailsModel>> getAllProviders() async {
    final res = await api.get("/api/providers");
    return (res as List)
        .map((e) => ProviderDetailsModel.fromJson(e))
        .toList();
  }

  /// 🔹 Filter providers by category
  Future<List<ProviderDetailsModel>> getProvidersByCategory(String categoryId) async {
    final res =
        await api.get("/api/providers?serviceCategoryId=$categoryId");
    return (res as List)
        .map((e) => ProviderDetailsModel.fromJson(e))
        .toList();
  }
}
