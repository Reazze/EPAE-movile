import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/router/session_failure_handler.dart';
import '../../dashboard_providers.dart';
import '../../domain/entities/attendance_filter.dart';
import '../../domain/entities/attendance_summary.dart';

final attendanceSummaryProvider = FutureProvider.autoDispose
    .family<AttendanceSummary, AttendanceFilter>((ref, filter) async {
  final result = await ref.watch(getAttendanceSummaryUseCaseProvider)(
    filter: filter.withoutStatus(),
  );

  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (summary) => summary,
  );
});