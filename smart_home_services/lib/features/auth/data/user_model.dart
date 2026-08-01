// features/auth/data/user_model.dart

class UserModel {
  final String id;
  final String email;
  final String role;
  final String firstName;
  final String lastName;
  final String token;

  UserModel({
    required this.id,
    required this.email,
    required this.role,
    required this.firstName,
    required this.lastName,
    required this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["user"]["id"],
      email: json["user"]["email"],
      role: json["user"]["role"],
      firstName: json["user"]["firstName"],
      lastName: json["user"]["lastName"],
      token: json["token"], // ← أهم شيء
    );
  }
}
