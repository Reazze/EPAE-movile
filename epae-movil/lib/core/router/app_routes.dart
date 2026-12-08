import 'session_state.dart';

abstract final class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const deviceBlocked = '/device-blocked';

  static const studentHome = '/student';
  static const teacherHome = '/teacher';

  static const teacherProfile = '/teacher/profile';

  static const sessionQrPattern = '/teacher/session/:id/qr';
  static String sessionQr(String id) =>
      '/teacher/session/${Uri.encodeComponent(id)}/qr';

  static const sessionDetailPattern = '/teacher/session/:id';
  static String sessionDetail(String id) =>
      '/teacher/session/${Uri.encodeComponent(id)}';
      
  static const justificationInbox = '/teacher/justifications';
  static const justificationReviewPattern = '/teacher/justifications/:id';
  static String justificationReview(String id) =>
      '/teacher/justifications/${Uri.encodeComponent(id)}';
      
  static const teacherReports = '/teacher/reports';
  static const moduleReportPattern = '/teacher/reports/modules/:id';
  static String moduleReport(String id) =>
      '/teacher/reports/modules/${Uri.encodeComponent(id)}';
  static const justificationsReport = '/teacher/reports/justifications';

  static const history = '/history';
  static const profile = '/profile';

  static const scan = '/scan';
  static const manualCode = '/manual-code';
  static const offlineQueue = '/offline-queue';
  static const newJustification = '/justifications/new';

  static const _studentOnly = [
    studentHome,
    history,
    profile,
    scan,
    manualCode,
    offlineQueue,
    '/justifications',
  ];

  static const _teacherOnly = [teacherHome];

  static String homeFor(UserRole? role) =>
      role == UserRole.teacher ? teacherHome : studentHome;

  static bool isAllowed(UserRole? role, String location) {
    bool matches(List<String> prefixes) =>
        prefixes.any((p) => location == p || location.startsWith('$p/'));

    if (matches(_teacherOnly)) return role == UserRole.teacher;
    if (matches(_studentOnly)) return role == UserRole.student;
    return true;
  }
}