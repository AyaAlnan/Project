// features/provider/logic/provider_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/provider_repository.dart';
import 'provider_state.dart';

class ProviderCubit extends Cubit<ProviderState> {
  final ProviderRepository repo;

  ProviderCubit(this.repo) : super(ProviderInitial());

  registerProvider(Map<String, dynamic> body) async {
    try {
      emit(ProviderLoading());
      final provider = await repo.registerProvider(body);
      emit(ProviderSuccess(provider));
    } catch (e) {
      emit(ProviderError(e.toString()));
    }
  }
 
  Future<void> loadMyProfile() async {
    try {
      emit(ProviderLoading());
      final provider = await repo.getMyProviderProfile();
      emit(ProviderSuccess(provider));
    } catch (e) {
      emit(ProviderError(e.toString()));
    }
  }
}

