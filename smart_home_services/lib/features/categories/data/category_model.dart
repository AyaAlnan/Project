// features/home/models/category_model.dart

class CategoryModel {
  final String id;
  final String name;
  final String description;
  final String icon;
  final int basePrice;
  final bool isActive;

  CategoryModel({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.basePrice,
    required this.isActive,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json["_id"] ?? "",
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      icon: json["icon"] ?? "",
      basePrice: json["basePrice"] ?? 0,
      isActive: json["isActive"] ?? true,
    );
  }
}
