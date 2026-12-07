import '../../../../core/network/json_utils.dart';
import '../../../../core/router/session_state.dart';
import '../../../auth/data/models/user_model.dart';
import '../../domain/entities/module_info.dart';
import '../../domain/entities/profile_details.dart';
import '../../domain/entities/user_profile.dart';

abstract final class UserProfileModel {
  static UserProfile fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);
    final role = UserModel.parseRole(data['role']);

    return UserProfile(
      id: data['id'].toString(),
      dni: data['dni'].toString(),
      fullName: (data['full_name'] ?? data['name'] ?? '—').toString(),
      role: role,
      email: data['email'] as String?,
      phone: data['phone'] as String?,
      birthDate: _date(data['birth_date']),
      address: data['address'] as String?,
      hasPhoto: data['has_photo'] == true,
      details: role == UserRole.teacher
          ? _teacher(data['teacher'] as Map<String, dynamic>? ?? const {})
          : _student(data['student'] as Map<String, dynamic>? ?? const {}),
    );
  }

  static StudentDetails _student(Map<String, dynamic> data) {
    return StudentDetails(
      modules: _modules(data['modules']),
      studentCode: data['student_code'] as String?,
      program: data['program'] as String?,
      cycle: data['cycle'] as String?,
      enrollmentStatus: switch ((data['enrollment_status'] as String?)?.toUpperCase()) {
        'ACTIVE' => EnrollmentStatus.active,
        'SUSPENDED' => EnrollmentStatus.suspended,
        'GRADUATED' => EnrollmentStatus.graduated,
        _ => null,
      },
      enrolledSince: _date(data['enrolled_since']),
    );
  }

  static TeacherDetails _teacher(Map<String, dynamic> data) {
    return TeacherDetails(
      modules: _modules(data['modules']),
      employeeCode: data['employee_code'] as String?,
      specialty: data['specialty'] as String?,
      position: data['position'] as String?,
      hiredSince: _date(data['hired_since']),
    );
  }

  static List<ModuleInfo> _modules(Object? raw) {
    return (raw as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(
          (m) => ModuleInfo(
            id: (m['module_id'] ?? m['id']).toString(),
            name: (m['module_name'] ?? m['name'] ?? '—').toString(),
            classroom: m['classroom'] as String?,
            schedule: m['schedule'] as String?,
            teacherName: m['teacher_name'] as String?,
            studentCount: (m['student_count'] as num?)?.toInt(),
          ),
        )
        .toList();
  }

  static DateTime? _date(Object? raw) =>
      raw is String ? DateTime.tryParse(raw) : null;
}