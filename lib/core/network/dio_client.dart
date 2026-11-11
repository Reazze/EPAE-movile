import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_config.dart';
import '../utils/device_info_service.dart';
import 'auth_interceptor.dart';
import 'auth_token_storage.dart';
import 'error_interceptor.dart';

class SessionExpiredNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void notify() => state++;
}

final sessionExpiredProvider =
    NotifierProvider<SessionExpiredNotifier, int>(SessionExpiredNotifier.new);

final dioProvider = Provider<Dio>((ref) {
  if (kReleaseMode && !AppConfig.baseUrl.startsWith('https://')) {
    throw StateError('API_BASE_URL debe usar HTTPS en producción.');
  }

  final options = BaseOptions(
    baseUrl: AppConfig.baseUrl,
    connectTimeout: AppConfig.connectTimeout,
    receiveTimeout: AppConfig.receiveTimeout,
    sendTimeout: AppConfig.sendTimeout,
    headers: const {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  );

  final dio = Dio(options);
  final refreshDio = Dio(options.copyWith())
    ..interceptors.add(ErrorInterceptor());

  dio.interceptors.addAll([
    AuthInterceptor(
      dio: dio,
      refreshDio: refreshDio,
      tokens: ref.watch(authTokenStorageProvider),
      device: ref.watch(deviceInfoServiceProvider),
      onSessionExpired: () =>
          ref.read(sessionExpiredProvider.notifier).notify(),
    ),
    ErrorInterceptor(),
    if (kDebugMode)
      LogInterceptor(
        requestHeader: false,
        requestBody: false,
        responseBody: false,
      ),
  ]);

  return dio;
});