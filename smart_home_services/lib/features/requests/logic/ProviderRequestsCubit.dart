
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/ProviderRequestsRepo.dart';
import 'ProviderRequestsState.dart';

class ProviderRequestsCubit extends Cubit<ProviderRequestsState> {
  final ProviderRequestsRepository repo;

  ProviderRequestsCubit(this.repo) : super(ProviderRequestsInitial());

  /// تحميل الطلبات
  Future<void> loadRequests() async {
    emit(ProviderRequestsLoading());
    try {
      final requests = await repo.getProviderRequests();
      emit(ProviderRequestsLoaded(requests));
    } catch (e) {
      emit(ProviderRequestsError(e.toString()));
    }
  }

  /// قبول طلب
  Future<void> accept(String id) async {
    try {
      await repo.acceptRequest(id);
      emit(ProviderRequestAccepted(id));
      loadRequests();
    } catch (e) {
      emit(ProviderRequestsError(e.toString()));
    }
  }

  /// رفض طلب
  Future<void> reject(String id) async {
    try {
      await repo.rejectRequest(id);
      emit(ProviderRequestRejected(id));
      loadRequests();
    } catch (e) {
      emit(ProviderRequestsError(e.toString()));
    }
  }

  /// بدء العمل
  Future<void> start(String id) async {
    try {
      await repo.startRequest(id);
      emit(ProviderRequestStarted(id));
      loadRequests();
    } catch (e) {
      emit(ProviderRequestsError(e.toString()));
    }
  }

  /// إكمال الطلب
  Future<void> complete(String id, double amount) async {
    try {
      await repo.completeRequest(id, amount);
      emit(ProviderRequestCompleted(id));
      loadRequests();
    } catch (e) {
      emit(ProviderRequestsError(e.toString()));
    }
  }
}
