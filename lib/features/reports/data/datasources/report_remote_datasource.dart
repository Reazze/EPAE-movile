import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../justification/data/models/justification_review_model.dart';
import '../../domain/entities/justifications_report.dart';
import '../../domain/entities/module_overview.dart';
import '../../domain/entities/module_report.dart';
import '../models/teacher_report_models.dart';

class ReportRemoteDataSource {
  const ReportRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<ModuleOverview>> getTeacherModules({DateTime? month}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.teacherModulesReport,
      queryParameters: {if (month != null) 'month': _month(month)},
    );
    return _parse(response, ModuleOverviewModel.listFromJson);
  }

  Future<ModuleReport> getModuleReport(String moduleId, {DateTime? month}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.teacherModuleReport(moduleId),
      queryParameters: {if (month != null) 'month': _month(month)},
    );
    return _parse(response, ModuleReportModel.fromJson);
  }

  Future<JustificationsReport> getJustificationsReport({
    required DateTime from,
    required DateTime to,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.justificationsReport,
      queryParameters: {'from': _date(from), 'to': _date(to)},
    );

    final items = _parse(response, JustificationReviewModel.listFromJson);
    return JustificationsReport(from: from, to: to, items: items);
  }

  static String _two(int value) => value.toString().padLeft(2, '0');
  static String _month(DateTime d) => '${d.year}-${_two(d.month)}';
  static String _date(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)}';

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