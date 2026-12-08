import 'package:equatable/equatable.dart';

import 'attendance_counts.dart';

class ModuleSummary extends Equatable {
  const ModuleSummary({
    required this.id,
    required this.name,
    required this.counts,
  });

  final String id;
  final String name;
  final AttendanceCounts counts;

  @override
  List<Object?> get props => [id, name, counts];
}