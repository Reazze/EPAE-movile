import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_config.dart';
import '../../domain/entities/attendance_alert.dart';
import '../../domain/usecases/evaluate_attendance_alert.dart';
import 'attendance_summary_provider.dart';
import '../../domain/entities/attendance_filter.dart';

final attendanceAlertProvider = Provider.autoDispose<AttendanceAlert?>((ref) {
    final summary =
      ref.watch(attendanceSummaryProvider(const AttendanceFilter())).valueOrNull;
  if (summary == null) return null;

  const evaluate = EvaluateAttendanceAlert(
    minRate: AppConfig.minAttendanceRate,
    warningRate: AppConfig.warningAttendanceRate,
    minSessions: AppConfig.minSessionsForAlert,
  );
  return evaluate(summary);
});