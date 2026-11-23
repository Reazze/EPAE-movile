import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../attendance/domain/entities/attendance_status.dart';
import '../../domain/entities/attendance_filter.dart';

class HistoryFiltersNotifier extends Notifier<AttendanceFilter> {
  @override
  AttendanceFilter build() => const AttendanceFilter();

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  void setMonth(DateTime month) {
    state = AttendanceFilter(
      from: DateTime(month.year, month.month),
      to: DateTime(month.year, month.month + 1, 0),
      moduleId: state.moduleId,
      status: state.status,
    );
  }

  void setRange(DateTime from, DateTime to) {
    state = AttendanceFilter(
      from: _day(from),
      to: _day(to),
      moduleId: state.moduleId,
      status: state.status,
    );
  }

  void clearPeriod() {
    state = AttendanceFilter(moduleId: state.moduleId, status: state.status);
  }

  void setModule(String? moduleId) {
    state = AttendanceFilter(
      from: state.from,
      to: state.to,
      moduleId: moduleId,
      status: state.status,
    );
  }

  void setStatus(AttendanceStatus? status) {
    state = AttendanceFilter(
      from: state.from,
      to: state.to,
      moduleId: state.moduleId,
      status: status,
    );
  }

  void clearAll() => state = const AttendanceFilter();
}

final historyFiltersProvider =
    NotifierProvider<HistoryFiltersNotifier, AttendanceFilter>(
  HistoryFiltersNotifier.new,
);