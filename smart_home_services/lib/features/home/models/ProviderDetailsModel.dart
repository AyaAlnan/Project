// features/home/models/ProviderDetailsModel.dart

class ProviderDetailsModel {
  final String id;
  final String userId;
  final String firstName;
  final String lastName;
  final String categoryName;
  final String categoryId;
  final String addressLine;
  final String bio;
  final int experienceYears;
  final double rating;
  final int reviewsCount;
  final int serviceRadiusKm;
  final int basePrice;

  ProviderDetailsModel({
    required this.id,
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.categoryName,
    required this.categoryId,
    required this.addressLine,
    required this.bio,
    required this.experienceYears,
    required this.rating,
    required this.reviewsCount,
    required this.serviceRadiusKm,
    required this.basePrice,
  });

  factory ProviderDetailsModel.fromJson(Map<String, dynamic> json) {
    final user = json["userId"] ?? {};
    final category = json["serviceCategoryId"] ?? {};

    return ProviderDetailsModel(
      id: json["_id"] ?? "",
      userId: user["_id"] ?? "",
      firstName: user["firstName"] ?? "",
      lastName: user["lastName"] ?? "",
      categoryName: category["name"] ?? "",
      categoryId: category["_id"] ?? "",
      addressLine: json["addressLine"] ?? "",
      bio: json["bio"] ?? "",
      experienceYears: json["experienceYears"] ?? 0,
      rating: (json["averageRating"] ?? 0).toDouble(),
      reviewsCount: json["totalCompletedJobs"] ?? 0,
      serviceRadiusKm: json["serviceRadiusKm"] ?? 0,
      basePrice: category["basePrice"] ?? 0,
    );
  }
}
