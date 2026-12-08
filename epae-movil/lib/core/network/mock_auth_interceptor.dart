import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';

class MockAuthInterceptor extends Interceptor {
  static const _accounts = <String, Map<String, dynamic>>{
    '70302213': {
      'id': 'mock-student-2',
      'dni': '70302213',
      'full_name': 'Estudiante Demo',
      'role': 'student',
      'email': 'estudiante.demo@epae.test',
    },
    '12345678': {
      'id': 'mock-student-1',
      'dni': '12345678',
      'full_name': 'Ana Demo Estudiante',
      'role': 'student',
      'email': 'ana.demo@epae.test',
    },
    '87654321': {
      'id': 'mock-teacher-1',
      'dni': '87654321',
      'full_name': 'Carlos Demo Docente',
      'role': 'teacher',
      'email': 'carlos.demo@epae.test',
    },
  };
  static const _passwords = <String, String>{
    '70302213': 'Estudiante1234',
    '12345678': 'Demo1234',
    '87654321': 'Demo1234',
  };

  String? _accessToken;
  String? _refreshToken;
  Map<String, dynamic>? _user;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    final path = options.path;
    if (path == ApiEndpoints.login && options.method == 'POST') {
      _login(options, handler);
    } else if (path == ApiEndpoints.me && options.method == 'GET') {
      _me(options, handler);
    } else if (path == ApiEndpoints.refresh && options.method == 'POST') {
      _refresh(options, handler);
    } else if (path == ApiEndpoints.logout && options.method == 'POST') {
      _logout(options, handler);
    } else {
      handler.next(options);
    }
  }

  void _login(RequestOptions options, RequestInterceptorHandler handler) {
    final body = options.data;
    final dni = body is Map ? body['dni'] : null;
    final password = body is Map ? body['password'] : null;
    final user = dni is String ? _accounts[dni] : null;

    if (user == null || password != _passwords[dni]) {
      _reject(options, handler, 401, 'DNI o contraseña incorrectos.');
      return;
    }

    _user = user;
    _accessToken = 'mock-access-$dni';
    _refreshToken = 'mock-refresh-$dni';
    _resolve(options, handler, {
      'data': {
        'access_token': _accessToken,
        'refresh_token': _refreshToken,
        'user': user,
        'device_just_bound': false,
      },
    });
  }

  void _me(RequestOptions options, RequestInterceptorHandler handler) {
    if (_user == null ||
        options.headers['Authorization'] != 'Bearer $_accessToken') {
      _reject(options, handler, 401, 'La sesión de prueba no es válida.');
      return;
    }
    _resolve(
      options,
      handler,
      {
        'data': {'user': _user},
      },
    );
  }

  void _refresh(RequestOptions options, RequestInterceptorHandler handler) {
    final body = options.data;
    final token = body is Map ? body['refresh_token'] : null;
    if (_user == null || token != _refreshToken) {
      _reject(options, handler, 401, 'No se pudo renovar la sesión de prueba.');
      return;
    }

    _accessToken = 'mock-access-${_user!['dni']}';
    _resolve(options, handler, {
      'data': {
        'access_token': _accessToken,
        'refresh_token': _refreshToken,
      },
    });
  }

  void _logout(RequestOptions options, RequestInterceptorHandler handler) {
    _user = null;
    _accessToken = null;
    _refreshToken = null;
    handler.resolve(
      Response<void>(
        requestOptions: options,
        statusCode: 204,
      ),
    );
  }

  void _resolve(
    RequestOptions options,
    RequestInterceptorHandler handler,
    Map<String, dynamic> data,
  ) {
    handler.resolve(
      Response<Map<String, dynamic>>(
        requestOptions: options,
        statusCode: 200,
        data: data,
      ),
    );
  }

  void _reject(
    RequestOptions options,
    RequestInterceptorHandler handler,
    int statusCode,
    String message,
  ) {
    handler.reject(
      DioException(
        requestOptions: options,
        response: Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: statusCode,
          data: {'message': message},
        ),
        type: DioExceptionType.badResponse,
      ),
    );
  }
}
