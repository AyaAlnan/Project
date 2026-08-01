

class ProviderModel {
  // -------- الأساسي --------
  final String id;
  final String userId;
  final String serviceCategoryId;
  final String addressLine;
  final String bio;
  final int experienceYears;
  final double rating;
  final int reviewsCount;

  // -------- إضافي --------
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? categoryName;
  final int? basePrice;
  final int? serviceRadiusKm;

  ProviderModel({
    required this.id,
    required this.userId,
    required this.serviceCategoryId,
    required this.addressLine,
    required this.bio,
    required this.experienceYears,
    required this.rating,
    required this.reviewsCount,
    this.firstName,
    this.lastName,
    this.email,
    this.categoryName,
    this.basePrice,
    this.serviceRadiusKm,
  });

  factory ProviderModel.fromJson(Map<String, dynamic> json) {
    final user = json["userId"];
    final category = json["serviceCategoryId"];

    return ProviderModel(
      id: json["_id"] ?? "",
      userId: user is Map ? user["_id"] ?? "" : user ?? "",
      serviceCategoryId:
          category is Map ? category["_id"] ?? "" : category ?? "",
      addressLine: json["addressLine"] ?? "",
      bio: json["bio"] ?? "",
      experienceYears: json["experienceYears"] ?? 0,
      rating: (json["averageRating"] ?? 0).toDouble(),
      reviewsCount: json["totalCompletedJobs"] ?? 0,

      firstName: user is Map ? user["firstName"] : null,
      lastName: user is Map ? user["lastName"] : null,
      email: user is Map ? user["email"] : null,
      categoryName: category is Map ? category["name"] : null,
      basePrice: category is Map ? category["basePrice"] : null,
      serviceRadiusKm: json["serviceRadiusKm"],
    );
  }
}
