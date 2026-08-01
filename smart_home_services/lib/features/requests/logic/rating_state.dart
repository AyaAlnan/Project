// features/requests/logic/rating_state.dart
// // abstract class RatingState {}

// // class RatingInitial extends RatingState {}

// // class RatingLoading extends RatingState {}

// // class RatingSuccess extends RatingState {}

// // class RatingFailure extends RatingState {
// //   final String message;
// //   RatingFailure(this.message);
// // }
// // features/requests/logic/rating_state.dart

// abstract class RatingState {}

// class RatingInitial extends RatingState {}

// class RatingLoading extends RatingState {}

// class RatingSuccess extends RatingState {}

// class RatingFailure extends RatingState {
//   final String message;
//   RatingFailure(this.message);
// }
abstract class RatingState {}

class RatingInitial extends RatingState {}

class RatingLoading extends RatingState {}

class RatingSuccess extends RatingState {}

class RatingFailure extends RatingState {
  final String message;
  RatingFailure(this.message);
}
