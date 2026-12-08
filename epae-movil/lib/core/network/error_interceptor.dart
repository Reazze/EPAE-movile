import 'package:dio/dio.dart';

import '../errors/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.error is AppException) return handler.next(err);
    handler.next(err.copyWith(error: _map(err)));
  }

  AppException _map(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const TimeoutAppException();

      case DioExceptionType.connectionError:
        return const NetworkException();

      case DioExceptionType.badResponse:
        return _mapResponse(err.response);

      case DioExceptionType.cancel:
        return const ServerException('Solicitud cancelada.');

      case DioExceptionType.badCertificate:
        return const ServerException('Certificado de servidor inválido.');

      case DioExceptionType.unknown:
        return const NetworkException();
    }
  }

  AppException _mapResponse(Response<dynamic>? response) {
    final status = response?.statusCode;
    final body = response?.data;
    final map = body is Map<String, dynamic> ? body : const <String, dynamic>{};
    final message = map['message'] as String?;
    final code = map['code'] as String?;

    switch (status) {
      case 401:
        return message != null
            ? UnauthorizedException(message)
            : const UnauthorizedException();
      case 403:
        if (code == 'DEVICE_MISMATCH') {
          return message != null
              ? DeviceMismatchException(message)
              : const DeviceMismatchException();
        }
        return ServerException(
          message ?? 'No tienes permisos para esta acción.',
          code: code,
          statusCode: 403,
        );
      case 422:
        return ValidationException(
          message ?? 'Datos inválidos.',
          fieldErrors: _parseFieldErrors(map['errors']),
        );
      default:
        return ServerException(
          message ?? 'Error del servidor.',
          code: code,
          statusCode: status,
        );
    }
  }

  Map<String, List<String>> _parseFieldErrors(Object? raw) {
    if (raw is! Map) return const {};
    return raw.map(
      (key, value) => MapEntry(
        key.toString(),
        value is List
            ? value.map((e) => e.toString()).toList()
            : [value.toString()],
      ),
    );
  }
}

/// Extrae la AppException de cualquier error capturado en un repositorio.
Object unwrapException(Object error) {
  if (error is DioException && error.error is AppException) {
    return error.error!;
  }
  return error;
}
