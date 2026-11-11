import 'session_state.dart';

abstract final class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const deviceBlocked = '/device-blocked';

  static const studentHome = '/student';
  static const teacherHome = '/teacher';
  static const history = '/history';

  static const scan = '/scan';
  static const manualCode = '/manual-code';
  static const offlineQueue = '/offline-queue';
  static const newJustification = '/justifications/new';

  static const _studentOnly = [
    studentHome,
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