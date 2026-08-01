// features/categories/data/category_repository.dart

import 'package:flutter_application_1/core/api_services.dart';
import 'package:flutter_application_1/features/categories/data/category_model.dart';

class CategoryRepository {
  final ApiService api = ApiService();

  Future<List<CategoryModel>> getCategories() async {
    final res = await api.get("/api/categories") as List;

    return res.map((e) => CategoryModel.fromJson(e)).toList();
  }
}
