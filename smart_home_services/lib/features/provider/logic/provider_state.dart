// // features/provider/logic/provider_state.dart
// abstract class ProviderState {}

// class ProviderInitial extends ProviderState {}

// class ProviderLoading extends ProviderState {}

// class ProviderSuccess extends ProviderState {
//   final dynamic provider;
//   ProviderSuccess(this.provider);
// }

// class ProviderError extends ProviderState {
//   final String message;
//   ProviderError(this.message);
// }
// // 
abstract class ProviderState {}

class ProviderInitial extends ProviderState {}

class ProviderLoading extends ProviderState {}

class ProviderSuccess extends ProviderState {
  final dynamic provider;
  ProviderSuccess(this.provider);
}

class ProviderError extends ProviderState {
  final String message;
  ProviderError(this.message);
}

// ✅ NEW STATES: Completed Requests
class ProviderCompletedLoading extends ProviderState {}

class ProviderCompletedLoaded extends ProviderState {
  final List<dynamic> requests;
  ProviderCompletedLoaded(this.requests);
}

class ProviderCompletedError extends ProviderState {
  final String message;
  ProviderCompletedError(this.message);
}
