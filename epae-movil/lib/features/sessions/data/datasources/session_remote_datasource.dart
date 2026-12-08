
import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/class_session.dart';
import '../../domain/entities/qr_token.dart';
import '../models/class_session_model.dart';
import '../models/qr_token_model.dart';
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../domain/entities/session_attendance.dart';
import '../../domain/entities/session_attendee.dart';
import '../models/session_attendance_model.dart';
import '../models/session_attendee_model.dart';

class SessionRemoteDataSource {
  const SessionRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<ClassSession>> getTodaySessions() async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.sessions,
      queryParameters: {'scope': 'today'},
    );

    return _parse(response, ClassSessionModel.listFromJson);
  }

  Future<SessionAttendance> getSessionAttendance(
    String sessionId,
  ) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.sessionAttendance(sessionId),
    );

    return _parse(response, SessionAttendanceModel.fromJson);
  }

  Future<SessionAttendee> adjustAttendance({
    required String sessionId,
    required String studentId,
    required AttendanceStatus status,
    required String reason,
  }) async {
    final response = await _dio.put<Map<String, dynamic>>(
      ApiEndpoints.sessionAttendanceStudent(sessionId, studentId),
      data: {
        'status': AttendanceStatusMapper.toApi(status),
        'reason': reason,
      },
    );

    return _parse(response, SessionAttendeeModel.fromJson);
  }

  Future<ClassSession> openSession(String id) async {
    final response =
        await _dio.post<Map<String, dynamic>>(ApiEndpoints.sessionOpen(id));

    return _parse(response, ClassSessionModel.fromJson);
  }

  Future<ClassSession> closeSession(String id) async {
    final response =
        await _dio.post<Map<String, dynamic>>(ApiEndpoints.sessionClose(id));

    return _parse(response, ClassSessionModel.fromJson);
  }

  Future<QrToken> fetchQrToken(String sessionId) async {
    final response = await _dio
        .get<Map<String, dynamic>>(ApiEndpoints.sessionQrToken(sessionId));

    return _parse(response, QrTokenModel.fromJson);
  }

  T _parse<T>(
    Response<Map<String, dynamic>> response,
    T Function(Map<String, dynamic>) parser,
  ) {
    final body = response.data;

    if (body == null) {
      throw const ServerException('Respuesta vacía del servidor.');
    }

    try {
      return parser(body);
    } on AppException {
      rethrow;
    } catch (_) {
      throw const ServerException('Respuesta inválida del servidor.');
    }
  }
}
