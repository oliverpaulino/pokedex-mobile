sealed class AppFailure implements Exception {
  final String message;

  const AppFailure(this.message);

  String get code;
}

class NetworkFailure extends AppFailure {
  const NetworkFailure() : super('Sin conexion a internet');

  @override
  String get code => 'network';
}

class TimeoutFailure extends AppFailure {
  const TimeoutFailure() : super('La solicitud tardo demasiado');

  @override
  String get code => 'timeout';
}

class GraphqlFailure extends AppFailure {
  const GraphqlFailure(super.message);

  @override
  String get code => 'graphql';
}

class PartialResponseFailure extends GraphqlFailure {
  const PartialResponseFailure(super.message);

  @override
  String get code => 'partial_response';
}

class RateLimitFailure extends AppFailure {
  const RateLimitFailure() : super('Demasiadas solicitudes');

  @override
  String get code => 'rate_limit';
}

class UnknownFailure extends AppFailure {
  const UnknownFailure() : super('Error desconocido');

  @override
  String get code => 'unknown';
}

class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message);

  @override
  String get code => 'validation';
}

class DatabaseFailure extends AppFailure {
  const DatabaseFailure() : super('Error al guardar los datos');

  @override
  String get code => 'database';
}
