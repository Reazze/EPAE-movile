import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/justification_review.dart';
import '../../domain/entities/justification_status.dart';
import '../../domain/entities/review_decision.dart';
import '../models/justification_review_model.dart';

class JustificationReviewRemoteDataSource {
  const JustificationReviewRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<JustificationReview>> getInbox(JustificationStatus status) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.justifications,
      queryParameters: {
        'status': switch (status) {
          JustificationStatus.pending => 'PENDING',
          JustificationStatus.approved => 'APPROVED',
          JustificationStatus.rejected => 'REJECTED',
        },
        'per_page': 100,
      },
    );
    return _parse(response, JustificationReviewModel.listFromJson);
  }

  Future<JustificationReview> review({
    required String id,
    required ReviewDecision decision,
    String? comment,
  }) async {
    final response = await _dio.patch<Map<String, dynamic>>(
      ApiEndpoints.justificationById(id),
      data: {
        'decision': decision == ReviewDecision.approve ? 'APPROVED' : 'REJECTED',
        if (comment != null) 'comment': comment,
      },
    );
    return _parse(response, JustificationReviewModel.fromJson);
  }

  Future<Uint8List> fetchAttachment(String id) async {
    final response = await _dio.get<List<int>>(
      ApiEndpoints.justificationAttachment(id),
      options: Options(
        responseType: ResponseType.bytes,
        receiveTimeout: AppConfig.uploadTimeout,
      ),
    );

    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) {
      throw const ServerException('El adjunto no está disponible.');
    }
    if (bytes.length > AppConfig.maxAttachmentBytes * 2) {
      throw const ServerException('El adjunto excede el tamaño permitido.');
    }
    return Uint8List.fromList(bytes);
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