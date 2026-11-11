import 'exceptions.dart';
import 'failures.dart';

Failure mapExceptionToFailure(Object error) {
  return switch (error) {
    final ValidationException e =>
      ValidationFailure(e.message, fieldErrors: e.fieldErrors),
    final ServerException e =>
      ServerFailure(e.message, code: e.code, statusCode: e.statusCode),
    final NetworkException e => NetworkFailure(e.message),
    final TimeoutAppException e => TimeoutFailure(e.message),
    final UnauthorizedException e => UnauthorizedFailure(e.message),
    final DeviceMismatchException e => DeviceMismatchFailure(e.message),
    final MockLocationException e => MockLocationFailure(e.message),
    final UntrustedDeviceException e => UntrustedDeviceFailure(e.message),
    final LocationException e => LocationFailure(e.message, code: e.code),
    final CacheException e => CacheFailure(e.message),
    _ => const UnknownFailure(),
  };
}