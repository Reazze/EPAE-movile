import '../../../../core/network/json_utils.dart';
import '../../../dashboard/domain/entities/attendance_counts.dart';
import '../../domain/entities/module_overview.dart';
import '../../domain/entities/module_report.dart';
import '../../domain/entities/student_attendance_row.dart';

AttendanceCounts _counts(Map<String, dynamic> data) => AttendanceCounts(
      onTimeCount: (data['on_time'] as num?)?.toInt() ?? 0,
      lateCount: (data['late'] as num?)?.toInt() ?? 0,
      absentCount: (data['absent'] as num?)?.toInt() ?? 0,
    );

abstract final class ModuleOverviewModel {
  static ModuleOverview fromJson(Map<String, dynamic> json) {
    return ModuleOverview(
      id: json['module_id'].toString(),
      name: json['module_name'] as String? ?? '—',
      sessionsHeld: (json['sessions_held'] as num?)?.toInt() ?? 0,
      studentCount: (json['student_count'] as num?)?.toInt() ?? 0,
      counts: _counts(json),
    );
  }

  static List<ModuleOverview> listFromJson(Map<String, dynamic> json) {
    return (json['data'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(fromJson)
        .toList();
  }
}

abstract final class ModuleReportModel {
  static ModuleReport fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    final students = (data['students'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(
          (s) => StudentAttendanceRow(
            studentId: s['student_id'].toString(),
            fullName: s['full_name'] as String? ?? '—',
            dni: s['dni'].toString(),
            counts: _counts(s),
          ),
        )
        .toList();

    return ModuleReport(
      module: ModuleOverviewModel.fromJson(data['module'] as Map<String, dynamic>),
      students: students,
    );
  }
}