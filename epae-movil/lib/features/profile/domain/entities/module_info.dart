import 'package:equatable/equatable.dart';

class ModuleInfo extends Equatable {
  const ModuleInfo({
    required this.id,
    required this.name,
    this.classroom,
    this.schedule,
    this.teacherName,
    this.studentCount,
  });

  final String id;
  final String name;
  final String? classroom;
  final String? schedule;
  final String? teacherName;
  final int? studentCount;

  @override
  List<Object?> get props =>
      [id, name, classroom, schedule, teacherName, studentCount];
}