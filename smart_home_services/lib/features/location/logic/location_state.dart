// features/location/data/location_state.dart


import 'package:flutter_application_1/features/location/models/location_model.dart';

abstract class LocationState {}

class LocationsInitial extends LocationState {}

class LocationsLoading extends LocationState {}

class LocationsLoaded extends LocationState {
  final List<LocationModel> locations;
  LocationsLoaded(this.locations);
}

class LocationsError extends LocationState {
  final String message;
  LocationsError(this.message);
}
