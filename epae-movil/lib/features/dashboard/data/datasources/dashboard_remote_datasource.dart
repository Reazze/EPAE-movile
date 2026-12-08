import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../attendance/data/models/attendance_wire_mappers.dart';
import '../../domain/entities/attendance_filter.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/entities/history_page.dart';
import '../models/attendance_summary_model.dart';
import '../models/history_page_model.dart';

class DashboardRemoteDataSource {
  const DashboardRemoteDataSource(this._dio);

  static const int pageSize = 20;

  final Dio _dio;

  Future<AttendanceSummary> getSummary(AttendanceFilter filter) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.monthlySummary,
      queryParameters: _params(filter, includeStatus: false),
    );
    return _parse(response, AttendanceSummaryModel.fromJson);
  }

  Future<HistoryPage> getHistory({
    required int page,
    required AttendanceFilter filter,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.attendanceHistory,
      queryParameters: {
        'page': page,
        'per_page': pageSize,
        ..._params(filter, includeStatus: true),
      },
    );
    return _parse(response, HistoryPageModel.fromJson);
  }

  static Map<String, dynamic> _params(
    AttendanceFilter filter, {
    required bool includeStatus,
  }) {
    return {
      if (filter.from != null) 'from': _date(filter.from!),
      if (filter.to != null) 'to': _date(filter.to!),
      if (filter.moduleId != null) 'module_id': filter.moduleId,
      if (includeStatus && filter.status != null)
        'status': AttendanceStatusMapper.toApi(filter.status!),
    };
  }

  static String _date(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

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