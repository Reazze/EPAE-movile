import '../../../../core/network/json_utils.dart';
import '../../domain/entities/attendance_counts.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/entities/module_summary.dart';

abstract final class AttendanceSummaryModel {
  static AttendanceSummary fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    final modules = (data['modules'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(
          (m) => ModuleSummary(
            id: m['module_id'].toString(),
            name: m['module_name'] as String,
            counts: _counts(m),
          ),
        )
        .toList();

    return AttendanceSummary(
      counts: _counts(data),
      modules: modules,
      period: data['period'] as String?,
    );
  }

  static AttendanceCounts _counts(Map<String, dynamic> data) {
    return AttendanceCounts(
      onTimeCount: (data['on_time'] as num?)?.toInt() ?? 0,
      lateCount: (data['late'] as num?)?.toInt() ?? 0,
      absentCount: (data['absent'] as num?)?.toInt() ?? 0,
    );
  }
}