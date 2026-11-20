import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../attendance/domain/entities/attendance_status.dart';

class HistoryFilters extends Equatable {
  const HistoryFilters({this.month, this.status});

  /// `null` = todo el semestre.
  final DateTime? month;

  /// `null` = todos los estados.
  final AttendanceStatus? status;

  @override
  List<Object?> get props => [month, status];
}

class HistoryFiltersNotifier extends Notifier<HistoryFilters> {
  @override
  HistoryFilters build() => const HistoryFilters();

  void setMonth(DateTime? month) =>
      state = HistoryFilters(month: month, status: state.status);

  void setStatus(AttendanceStatus? status) =>
      state = HistoryFilters(month: state.month, status: status);
}

final historyFiltersProvider =
    NotifierProvider<HistoryFiltersNotifier, HistoryFilters>(
  HistoryFiltersNotifier.new,
);