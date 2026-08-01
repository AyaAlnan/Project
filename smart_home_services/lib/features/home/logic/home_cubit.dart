// features/home/logic/home_cubit.dart

import 'package:flutter_application_1/features/categories/data/category_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/home_repo.dart';

import '../models/ProviderDetailsModel.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repo;

  HomeCubit(this.repo) : super(HomeInitial());

  List<CategoryModel> categories = [];
  List<ProviderDetailsModel> providers = [];
  List<ProviderDetailsModel> allProviders = [];

  /// 🔹 Load home data
  Future<void> loadHomeData() async {
    emit(HomeLoading());
    try {
      categories = await repo.getCategories();
      providers = await repo.getAllProviders();
      allProviders = List.from(providers);

      emit(HomeLoaded(
        categories: categories,
        providers: providers,
      ));
    } catch (e) {
      emit(HomeError("Failed to load home data"));
    }
  }

  /// 🔹 Filter by category
  Future<void> filterByCategory(String categoryId) async {
    emit(HomeLoading());
    try {
      providers = await repo.getProvidersByCategory(categoryId);
      emit(HomeLoaded(
        categories: categories,
        providers: providers,
      ));
    } catch (e) {
      emit(HomeError("Failed to filter providers"));
    }
  }

  /// 🔹 Reset filter
  void resetProviders() {
    providers = List.from(allProviders);
    emit(HomeLoaded(
      categories: categories,
      providers: providers,
    ));
  }
}
