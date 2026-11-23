import 'package:equatable/equatable.dart';

import 'module_overview.dart';
import 'student_attendance_row.dart';

class ModuleReport extends Equatable {
  const ModuleReport({required this.module, required this.students});

  final ModuleOverview module;
  final List<StudentAttendanceRow> students;

  @override
  List<Object?> get props => [module, students];
}