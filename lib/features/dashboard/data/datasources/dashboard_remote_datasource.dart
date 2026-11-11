import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/entities/history_page.dart';
import '../models/attendance_summary_model.dart';
import '../models/history_page_model.dart';

class DashboardRemoteDataSource {
  const DashboardRemoteDataSource(this._dio);

  static const int pageSize = 20;

  final Dio _dio;

  Future<AttendanceSummary> getSummary({DateTime? month}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.monthlySummary,
      queryParameters: {if (month != null) 'month': _monthParam(month)},
    );
    return _parse(response, AttendanceSummaryModel.fromJson);
  }

  Future<HistoryPage> getHistory({
    required int page,
    DateTime? month,
    AttendanceStatus? status,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.attendanceHistory,
      queryParameters: {
        'page': page,
        'per_page': pageSize,
        if (month != null) 'month': _monthParam(month),
        if (status != null) 'status': AttendanceStatusMapper.toApi(status),
      },
    );
    return _parse(response, HistoryPageModel.fromJson);
  }

  static String _monthParam(DateTime month) =>
      '${month.year}-${month.month.toString().padLeft(2, '0')}';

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