abstract final class ApiEndpoints {
  static const String _v1 = '/api/v1';

  // Auth
  static const String login = '$_v1/auth/login';
  static const String refresh = '$_v1/auth/refresh';
  static const String logout = '$_v1/auth/logout';
  static const String me = '$_v1/auth/me';
  static const String profile = '$_v1/profile';
  static const String profilePhoto = '$_v1/profile/photo';

  // Sesiones
  static const String sessions = '$_v1/sessions';
  static String sessionOpen(String id) =>
      '$sessions/${Uri.encodeComponent(id)}/open';
  static String sessionClose(String id) =>
      '$sessions/${Uri.encodeComponent(id)}/close';
  static String sessionQrToken(String id) =>
      '$sessions/${Uri.encodeComponent(id)}/qr-token';
  static String sessionAttendance(String id) =>
      '$sessions/${Uri.encodeComponent(id)}/attendance';
  static String sessionAttendanceStudent(String id, String studentId) =>
      '$sessions/${Uri.encodeComponent(id)}/attendance/${Uri.encodeComponent(studentId)}';

  // Asistencia
  static const String attendanceMark = '$_v1/attendance/mark';
  static const String attendanceSync = '$_v1/attendance/sync';
  static const String attendanceHistory = '$_v1/attendance/history';

  // Justificaciones
  static const String justifications = '$_v1/justifications';
  static String justificationById(String id) =>
      '$justifications/${Uri.encodeComponent(id)}';
  static String justificationAttachment(String id) =>
      '$justifications/${Uri.encodeComponent(id)}/attachment';

  // Reportes
  static const String monthlySummary = '$_v1/reports/monthly-summary';
  static const String teacherModulesReport = '$_v1/reports/teacher/modules';
  static String teacherModuleReport(String id) =>
      '$teacherModulesReport/${Uri.encodeComponent(id)}';
  static const String justificationsReport = '$_v1/reports/justifications';
}