import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';
import '../errors/exceptions.dart';
import '../utils/device_info_service.dart';
import 'auth_token_storage.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required Dio dio,
    required Dio refreshDio,
    required AuthTokenStorage tokens,
    required DeviceInfoService device,
    required void Function() onSessionExpired,
  })  : _dio = dio,
        _refreshDio = refreshDio,
        _tokens = tokens,
        _device = device,
        _onSessionExpired = onSessionExpired;

  static const _publicPaths = {ApiEndpoints.login, ApiEndpoints.refresh};
  static const _retriedFlag = 'retried';

  final Dio _dio;
  final Dio _refreshDio;
  final AuthTokenStorage _tokens;
  final DeviceInfoService _device;
  final void Function() _onSessionExpired;

  Future<bool>? _refreshing;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      options.headers['X-Device-UID'] = await _device.getDeviceUid();

      if (!_publicPaths.contains(options.path)) {
        final token = await _tokens.readAccessToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      }
      handler.next(options);
    } on AppException catch (e) {
      handler.reject(
        DioException(requestOptions: options, error: e),
        true,
      );
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final isUnauthorized = err.response?.statusCode == 401;

    if (!isUnauthorized ||
        _publicPaths.contains(options.path) ||
        options.extra[_retriedFlag] == true) {
      return handler.next(err);
    }

    final refreshed = await (_refreshing ??=
        _refreshToken().whenComplete(() => _refreshing = null));

    if (!refreshed) {
      await _tokens.clear();
      _onSessionExpired();
      return handler.next(err);
    }

    try {
      options.extra[_retriedFlag] = true;
      options.headers['Authorization'] =
          'Bearer ${await _tokens.readAccessToken()}';
      handler.resolve(await _dio.fetch<dynamic>(options));
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await _tokens.readRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) return false;

      final response = await _refreshDio.post<Map<String, dynamic>>(
        ApiEndpoints.refresh,
        data: {'refresh_token': refreshToken},
        options: Options(
          headers: {'X-Device-UID': await _device.getDeviceUid()},
        ),
      );

      final body = response.data ?? const <String, dynamic>{};
      final data = body['data'] is Map<String, dynamic>
          ? body['data'] as Map<String, dynamic>
          : body;

      final access = data['access_token'] as String?;
      if (access == null || access.isEmpty) return false;

      await _tokens.saveTokens(
        accessToken: access,
        refreshToken: data['refresh_token'] as String?,
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}