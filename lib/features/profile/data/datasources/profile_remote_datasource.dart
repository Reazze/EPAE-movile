import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/user_profile.dart';
import '../models/user_profile_model.dart';

class ProfileRemoteDataSource {
  const ProfileRemoteDataSource(this._dio);

  final Dio _dio;

  Future<UserProfile> getProfile() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.profile);

    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacía del servidor.');
    try {
      return UserProfileModel.fromJson(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta inválida del servidor.');
    }
  }

  Future<Uint8List> fetchPhoto() async {
    final response = await _dio.get<List<int>>(
      ApiEndpoints.profilePhoto,
      options: Options(responseType: ResponseType.bytes),
    );

    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) {
      throw const ServerException('La foto no está disponible.');
    }
    if (bytes.length > AppConfig.maxProfilePhotoBytes * 2) {
      throw const ServerException('La foto excede el tamaño permitido.');
    }
    return Uint8List.fromList(bytes);
  }

  Future<void> uploadPhoto(String path) async {
    final extension = path.split('.').last.toLowerCase();
    final form = FormData.fromMap({
      'photo': await MultipartFile.fromFile(
        path,
        filename: 'perfil_${DateTime.now().millisecondsSinceEpoch}.$extension',
      ),
    });

    await _dio.post<dynamic>(
      ApiEndpoints.profilePhoto,
      data: form,
      options: Options(
        contentType: Headers.multipartFormDataContentType,
        sendTimeout: AppConfig.uploadTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
      ),
    );
  }

  Future<void> removePhoto() async {
    await _dio.delete<dynamic>(ApiEndpoints.profilePhoto);
  }
}