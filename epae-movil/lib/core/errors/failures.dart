import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

typedef FutureEither<T> = Future<Either<Failure, T>>;

sealed class Failure extends Equatable {
  const Failure(this.message, {this.code});

  final String message;
  final String? code;

  @override
  List<Object?> get props => [message, code];
}

final class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code, this.statusCode});
  final int? statusCode;

  @override
  List<Object?> get props => [message, code, statusCode];
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Sin conexión a internet.']);
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure([super.message = 'Tiempo de espera agotado.']);
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'Sesión expirada.']);
}

final class DeviceMismatchFailure extends Failure {
  const DeviceMismatchFailure([
    super.message =
        'Dispositivo no autorizado. Contacte a la administración del CETPRO EPAE.',
  ]);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {this.fieldErrors = const {}});
  final Map<String, List<String>> fieldErrors;

  @override
  List<Object?> get props => [message, code, fieldErrors];
}

final class LocationFailure extends Failure {
  const LocationFailure(super.message, {super.code});
}

final class MockLocationFailure extends Failure {
  const MockLocationFailure([
    super.message = 'Desactive la ubicación simulada para marcar asistencia.',
  ]);
}

final class UntrustedDeviceFailure extends Failure {
  const UntrustedDeviceFailure([
    super.message = 'Este dispositivo no cumple los requisitos de seguridad.',
  ]);
}

final class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Error de almacenamiento local.']);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Ocurrió un error inesperado.']);
}