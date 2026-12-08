sealed class AppException implements Exception {
  const AppException(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => '$runtimeType(code: $code, message: $message)';
}

final class ServerException extends AppException {
  const ServerException(super.message, {super.code, this.statusCode});
  final int? statusCode;
}

final class NetworkException extends AppException {
  const NetworkException([super.message = 'Sin conexión a internet.']);
}

final class TimeoutAppException extends AppException {
  const TimeoutAppException([super.message = 'Tiempo de espera agotado.']);
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Sesión expirada.']);
}

final class DeviceMismatchException extends AppException {
  const DeviceMismatchException([
    super.message = 'Este dispositivo no coincide con el registrado.',
  ]);
}

final class ValidationException extends AppException {
  const ValidationException(super.message, {this.fieldErrors = const {}});
  final Map<String, List<String>> fieldErrors;
}

final class LocationException extends AppException {
  const LocationException(super.message, {super.code});
}

final class MockLocationException extends AppException {
  const MockLocationException([
    super.message = 'Se detectó ubicación simulada (GPS falso).',
  ]);
}

final class UntrustedDeviceException extends AppException {
  const UntrustedDeviceException([
    super.message = 'Dispositivo no seguro (root/jailbreak).',
  ]);
}

final class CacheException extends AppException {
  const CacheException([super.message = 'Error de almacenamiento local.']);
}