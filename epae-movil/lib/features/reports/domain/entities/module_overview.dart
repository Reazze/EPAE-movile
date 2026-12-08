import 'package:equatable/equatable.dart';

import '../../../dashboard/domain/entities/attendance_counts.dart';

class ModuleOverview extends Equatable {
  const ModuleOverview({
    required this.id,
    required this.name,
    required this.sessionsHeld,
    required this.studentCount,
    required this.counts,
  });

  final String id;
  final String name;
  final int sessionsHeld;
  final int studentCount;
  final AttendanceCounts counts;

  @override
  List<Object?> get props => [id, name, sessionsHeld, studentCount, counts];
}