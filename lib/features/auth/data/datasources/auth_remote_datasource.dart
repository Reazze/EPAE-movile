import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/device_info_service.dart';
import '../models/login_response_model.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._dio, this._device);

  final Dio _dio;
  final DeviceInfoService _device;

  Future<LoginResponseModel> login({
    required String dni,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.login,
      data: {
        'dni': dni,
        'password': password,
        'device_uid': await _device.getDeviceUid(),
        'device_name': await _device.getDeviceModel(),
        'platform': _device.platform,
      },
    );
    return _parse(response, LoginResponseModel.fromJson);
  }

  Future<UserModel> me() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.me);
    return _parse(response, (json) {
      final data = json['data'] is Map<String, dynamic>
          ? json['data'] as Map<String, dynamic>
          : json;
      final user = data['user'] is Map<String, dynamic>
          ? data['user'] as Map<String, dynamic>
          : data;
      return UserModel.fromJson(user);
    });
  }

  Future<void> logout() async {
    await _dio.post<void>(ApiEndpoints.logout);
  }

  T _parse<T>(
    Response<Map<String, dynamic>> response,
    T Function(Map<String, dynamic>) parser,
  ) {
    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacía del servidor.');
    try {
      return parser(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta inválida del servidor.');
    }
  }
}