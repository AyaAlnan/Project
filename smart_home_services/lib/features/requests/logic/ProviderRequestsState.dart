
import '../models/request_model.dart';

abstract class ProviderRequestsState {}

class ProviderRequestsInitial extends ProviderRequestsState {}

class ProviderRequestsLoading extends ProviderRequestsState {}

class ProviderRequestsLoaded extends ProviderRequestsState {
  final List<RequestModel> requests;
  ProviderRequestsLoaded(this.requests);
}

class ProviderRequestsError extends ProviderRequestsState {
  final String message;
  ProviderRequestsError(this.message);
}

/// -------- ACTION STATES (القديم) --------

class ProviderRequestAccepted extends ProviderRequestsState {
  final String id;
  ProviderRequestAccepted(this.id);
}

class ProviderRequestRejected extends ProviderRequestsState {
  final String id;
  ProviderRequestRejected(this.id);
}

class ProviderRequestStarted extends ProviderRequestsState {
  final String id;
  ProviderRequestStarted(this.id);
}

class ProviderRequestCompleted extends ProviderRequestsState {
  final String id;
  ProviderRequestCompleted(this.id);
}
