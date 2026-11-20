import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:epae/core/constants/api_endpoints.dart';
import 'package:epae/core/network/mock_auth_interceptor.dart';

void main() {
  late Dio dio;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://mock.test'))
      ..interceptors.add(MockAuthInterceptor());
  });

  test('authenticates test account and returns the user from /me', () async {
    final login = await dio.post<Map<String, dynamic>>(
      ApiEndpoints.login,
      data: {'dni': '70302213', 'password': 'Estudiante1234'},
    );
    final token = login.data!['data']['access_token'] as String;

    final me = await dio.get<Map<String, dynamic>>(
      ApiEndpoints.me,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    expect(me.data!['data']['user']['role'], 'student');
  });

  test('rejects invalid credentials', () async {
    await expectLater(
      dio.post<Map<String, dynamic>>(
        ApiEndpoints.login,
        data: {'dni': '12345678', 'password': 'incorrecta'},
      ),
      throwsA(
        isA<DioException>().having(
          (error) => error.response?.statusCode,
          'statusCode',
          401,
        ),
      ),
    );
  });

  test('clears the mock session on logout', () async {
    final login = await dio.post<Map<String, dynamic>>(
      ApiEndpoints.login,
      data: {'dni': '87654321', 'password': 'Demo1234'},
    );
    final token = login.data!['data']['access_token'] as String;
    await dio.post<void>(
      ApiEndpoints.logout,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    await expectLater(
      dio.get<Map<String, dynamic>>(
        ApiEndpoints.me,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      ),
      throwsA(isA<DioException>()),
    );
  });
}
