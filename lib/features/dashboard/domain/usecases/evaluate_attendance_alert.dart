import '../entities/attendance_alert.dart';
import '../entities/attendance_summary.dart';

class EvaluateAttendanceAlert {
  const EvaluateAttendanceAlert({
    required this.minRate,
    required this.warningRate,
    required this.minSessions,
  });

  final double minRate;
  final double warningRate;
  final int minSessions;

  AttendanceAlert? call(AttendanceSummary summary) {
    final critical = <String>[];
    final warning = <String>[];

    for (final module in summary.modules) {
      final counts = module.counts;
      if (counts.total < minSessions) continue;

      if (counts.attendanceRate < minRate) {
        critical.add(module.name);
      } else if (counts.attendanceRate < warningRate) {
        warning.add(module.name);
      }
    }

    final overall = summary.counts;
    final evaluable = overall.total >= minSessions;
    final rate = overall.attendanceRate;

    if (critical.isNotEmpty || (evaluable && rate < minRate)) {
      return AttendanceAlert(
        level: AlertLevel.critical,
        overallRate: rate,
        modules: critical,
      );
    }
    if (warning.isNotEmpty || (evaluable && rate < warningRate)) {
      return AttendanceAlert(
        level: AlertLevel.warning,
        overallRate: rate,
        modules: warning,
      );
    }
    return null;
  }
}