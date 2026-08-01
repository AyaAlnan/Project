// features/wallet/logic/wallet_cubit.dart
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../data/wallet_repository.dart';
// import 'wallet_state.dart';

// class WalletCubit extends Cubit<WalletState> {
//   final WalletRepository repo;

//   WalletCubit(this.repo) : super(WalletInitial());

//   Future<void> loadWallet() async {
//     emit(WalletLoading());
//     try {
//       final data = await repo.getWallet();
//       emit(WalletLoaded(
//         balance: (data["balance"] as num).toDouble(),
//         transactions: data["transactions"],
//       ));
//     } catch (e) {
//       emit(WalletError(e.toString()));
//     }
//   }
// }
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/wallet_repository.dart';
import 'wallet_state.dart';

class WalletCubit extends Cubit<WalletState> {
  final WalletRepository repo;

  WalletCubit(this.repo) : super(WalletInitial());

  Future<void> loadWallet() async {
    emit(WalletLoading());
    try {
      final data = await repo.getWallet();
      emit(
        WalletLoaded(
          balance: (data["balance"] as num).toDouble(),
          transactions: data["transactions"],
        ),
      );
    } catch (e) {
      // 🔐 إذا ما في token → لا نعتبرها error
      if (e.toString().contains("No token")) {
        emit(WalletInitial());
      } else {
        emit(WalletError(e.toString()));
      }
    }
  }
}
