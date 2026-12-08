import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/justification.dart';
import '../models/justification_model.dart';

class JustificationRemoteDataSource {
  const JustificationRemoteDataSource(this._dio);

  final Dio _dio;

  Future<Justification> create({
    required String attendanceId,
    required String reason,
    String? attachmentPath,
  }) async {
    final form = FormData.fromMap({
      'attendance_id': attendanceId,
      'reason': reason,
      if (attachmentPath != null)
        'attachment': await MultipartFile.fromFile(
          attachmentPath,
          filename: _safeName(attachmentPath),
        ),
    });

    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.justifications,
      data: form,
      options: Options(
        contentType: Headers.multipartFormDataContentType,
        sendTimeout: AppConfig.uploadTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
      ),
    );

    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacía del servidor.');
    try {
      return JustificationModel.fromJson(body);
    } catch (_) {
      throw const ServerException('Respuesta inválida del servidor.');
    }
  }

  /// Nombre regenerado: no expone rutas ni nombres locales del equipo.
  static String _safeName(String path) {
    final extension = path.split('.').last.toLowerCase();
    return 'certificado_${DateTime.now().millisecondsSinceEpoch}.$extension';
  }
}