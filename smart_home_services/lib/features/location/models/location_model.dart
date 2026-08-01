// features/location/models/location_model.dart
class LocationModel {
  final String id;
  final String locationName;
  final double latitude;
  final double longitude;
  final String street;
  final String buildingFloor;
  final String additionalNotes;
  final bool isDefault;

  LocationModel({
    required this.id,
    required this.locationName,
    required this.latitude,
    required this.longitude,
    required this.street,
    required this.buildingFloor,
    required this.additionalNotes,
    required this.isDefault,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json["_id"],
      locationName: json["locationName"],
      latitude: (json["latitude"] as num).toDouble(),
      longitude: (json["longitude"] as num).toDouble(),
      street: json["street"] ?? "",
      buildingFloor: json["buildingFloor"] ?? "",
      additionalNotes: json["additionalNotes"] ?? "",
      isDefault: json["isDefault"] ?? false,
    );
  }
}
