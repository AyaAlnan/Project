// features/requests/logic/rating_cubit.dart
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../data/request_repo.dart';
// import 'rating_state.dart';

// class RatingCubit extends Cubit<RatingState> {
//   final RequestRepository repo;

//   RatingCubit(this.repo) : super(RatingInitial());

//   Future<void> sendRating({
//     required String requestId,
//     required int score,
//     required String comment,
//   }) async {
//     emit(RatingLoading());

//     final ok = await repo.submitRating(
//       requestId: requestId,
//       score: score,
//       comment: comment,
//     );

//     if (ok) {
//       emit(RatingSuccess());
//     } else {
//       emit(RatingFailure("Failed to send rating"));
//     }
//   }
// }
// features/requests/logic/rating_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/request_repo.dart';
import 'rating_state.dart';

class RatingCubit extends Cubit<RatingState> {
  final RequestRepository repo;

  RatingCubit(this.repo) : super(RatingInitial());

  Future<void> sendRating({
    required String requestId,
    required int score,
    required String comment,
  }) async {
    emit(RatingLoading());

    final ok = await repo.submitRating(
      requestId: requestId,
      score: score,
      comment: comment,
    );

    if (ok) {
      emit(RatingSuccess());
    } else {
      emit(RatingFailure("Failed to send rating"));
    }
  }
}
