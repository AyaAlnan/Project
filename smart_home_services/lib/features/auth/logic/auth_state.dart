// features/auth/logic/auth_state.dart
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String token;
  final String role;
  final String userId;
  final String email;
  final String firstName;
  final String lastName;

  AuthSuccess({
    required this.token,
    required this.role,
    required this.userId,
    required this.email,
    required this.firstName,
    required this.lastName,
  });
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
