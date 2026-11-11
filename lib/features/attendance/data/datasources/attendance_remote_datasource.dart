import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/location_service.dart';
import '../../domain/entities/attendance_record.dart';
import '../../domain/entities/mark_source.dart';
import '../../domain/entities/pending_attendance.dart';
import '../../domain/entities/qr_payload.dart';
import '../models/attendance_record_model.dart';
import '../models/pending_attendance_model.dart';
import '../models/sync_item_result_model.dart';

class AttendanceRemoteDataSource {
  const AttendanceRemoteDataSource(this._dio);

  final Dio _dio;

  Future<AttendanceRecord> mark({
    required String clientId,
    required QrPayload payload,
    required MarkSource source,
    required GeoPosition position,
    required DateTime capturedAt,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.attendanceMark,
      data: {
        'client_id': clientId,
        'qr_payload': payload.value,
        'source': source.name,
        'latitude': position.latitude,
        'longitude': position.longitude,
        'accuracy': position.accuracy,
        'captured_at': capturedAt.toUtc().toIso8601String(),
      },
    );

    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacía del servidor.');
    try {
      return AttendanceRecordModel.fromJson(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta inválida del servidor.');
    }
  }

  /// Devuelve el resultado por `client_id`.
  Future<Map<String, SyncItemResultModel>> sync(
    List<PendingAttendance> items,
  ) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.attendanceSync,
      data: {'records': items.map(PendingAttendanceModel.toSyncJson).toList()},
    );

    final body = response.data;
    if (body == null) throw const ServerException('Respuesta vacía del servidor.');
    try {
      final data = body['data'] is Map<String, dynamic>
          ? body['data'] as Map<String, dynamic>
          : body;
      final results = (data['results'] as List<dynamic>? ?? const [])
          .cast<Map<String, dynamic>>()
          .map(SyncItemResultModel.fromJson);
      return {for (final r in results) r.clientId: r};
    } catch (_) {
      throw const ServerException('Respuesta inválida del servidor.');
    }
  }
}