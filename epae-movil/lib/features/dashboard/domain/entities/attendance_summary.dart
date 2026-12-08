import 'package:equatable/equatable.dart';

import 'attendance_counts.dart';
import 'module_summary.dart';

class AttendanceSummary extends Equatable {
  const AttendanceSummary({
    required this.counts,
    this.modules = const [],
    this.period,
  });

  final AttendanceCounts counts;
  final List<ModuleSummary> modules;
  final String? period;

  @override
  List<Object?> get props => [counts, modules, period];
}