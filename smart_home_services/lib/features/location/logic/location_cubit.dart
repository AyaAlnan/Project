// features/location/logic/location_cubit.dart


import 'package:flutter_application_1/features/location/data/location_repo.dart';
import 'package:flutter_application_1/features/location/logic/location_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocationCubit extends Cubit<LocationState> {
  final LocationRepository repo;

  LocationCubit(this.repo) : super(LocationsInitial());

  Future<void> loadLocations() async {
    emit(LocationsLoading());
    try {
      final locations = await repo.getLocations();
      emit(LocationsLoaded(locations));
    } catch (e) {
      emit(LocationsError(e.toString()));
    }
  }

  Future<void> addLocation(Map<String, dynamic> body) async {
    emit(LocationsLoading());
    try {
      await repo.addLocation(body);
      await loadLocations();
    } catch (e) {
      emit(LocationsError(e.toString()));
    }
  }

  Future<void> deleteLocation(String id) async {
    emit(LocationsLoading());
    try {
      await repo.deleteLocation(id);
      await loadLocations();
    } catch (e) {
      emit(LocationsError(e.toString()));
    }
  }

  Future<void> updateLocation(String id, Map<String, dynamic> body) async {
    emit(LocationsLoading());
    try {
      await repo.updateLocation(id, body);
      await loadLocations();
    } catch (e) {
      emit(LocationsError(e.toString()));
    }
  }

  Future<void> setDefaultLocation(String id) async {
    emit(LocationsLoading());
    try {
      await repo.setDefault(id);
      await loadLocations();
    } catch (e) {
      emit(LocationsError(e.toString()));
    }
  }
}
