import 'package:equatable/equatable.dart';

import 'module_info.dart';

enum EnrollmentStatus { active, suspended, graduated }

sealed class ProfileDetails extends Equatable {
  const ProfileDetails({this.modules = const []});

  final List<ModuleInfo> modules;
}

final class StudentDetails extends ProfileDetails {
  const StudentDetails({
    super.modules,
    this.studentCode,
    this.program,
    this.cycle,
    this.enrollmentStatus,
    this.enrolledSince,
  });

  final String? studentCode;
  final String? program;
  final String? cycle;
  final EnrollmentStatus? enrollmentStatus;
  final DateTime? enrolledSince;

  @override
  List<Object?> get props =>
      [modules, studentCode, program, cycle, enrollmentStatus, enrolledSince];
}

final class TeacherDetails extends ProfileDetails {
  const TeacherDetails({
    super.modules,
    this.employeeCode,
    this.specialty,
    this.position,
    this.hiredSince,
  });

  final String? employeeCode;
  final String? specialty;
  final String? position;
  final DateTime? hiredSince;

  @override
  List<Object?> get props =>
      [modules, employeeCode, specialty, position, hiredSince];
}