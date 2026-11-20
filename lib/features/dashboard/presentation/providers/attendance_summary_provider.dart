import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/router/session_failure_handler.dart';
import '../../dashboard_providers.dart';
import '../../domain/entities/attendance_summary.dart';

final attendanceSummaryProvider = FutureProvider.autoDispose
    .family<AttendanceSummary, DateTime?>((ref, month) async {
  final result =
      await ref.watch(getAttendanceSummaryUseCaseProvider)(month: month);

  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (summary) => summary,
  );
});