abstract final class ApiEndpoints {
  static const String _v1 = '/api/v1';

  // Auth
  static const String login = '$_v1/auth/login';
  static const String refresh = '$_v1/auth/refresh';
  static const String logout = '$_v1/auth/logout';
  static const String me = '$_v1/auth/me';

  // Sesiones
  static const String sessions = '$_v1/sessions';

  // Asistencia
  static const String attendanceMark = '$_v1/attendance/mark';
  static const String attendanceSync = '$_v1/attendance/sync';
  static const String attendanceHistory = '$_v1/attendance/history';

  // Justificaciones
  static const String justifications = '$_v1/justifications';

  // Reportes
  static const String monthlySummary = '$_v1/reports/monthly-summary';
}