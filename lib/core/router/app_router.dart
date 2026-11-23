import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';
import 'placeholder_page.dart';
import 'session_state.dart';
import '../../features/auth/presentation/screens/device_binding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/attendance/presentation/screens/manual_code_screen.dart';
import '../../features/attendance/presentation/screens/offline_queue_screen.dart';
import '../../features/attendance/presentation/screens/qr_scanner_screen.dart';
import '../../features/dashboard/presentation/screens/history_screen.dart';
import '../../features/dashboard/presentation/screens/student_home_screen.dart';
import '../../features/dashboard/presentation/widgets/student_shell.dart';
import '../../features/dashboard/domain/entities/history_item.dart';
import '../../features/justification/presentation/screens/justification_form_screen.dart';
import '../../features/dashboard/presentation/screens/teacher_home_screen.dart';
import '../../features/sessions/domain/entities/class_session.dart';
import '../../features/sessions/presentation/screens/session_qr_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/sessions/presentation/screens/session_monitor_screen.dart';
import '../../features/justification/domain/entities/justification_review.dart';
import '../../features/justification/presentation/screens/justification_inbox_screen.dart';
import '../../features/justification/presentation/screens/justification_review_screen.dart';
import '../../features/reports/presentation/screens/justifications_report_screen.dart';
import '../../features/reports/presentation/screens/module_report_screen.dart';
import '../../features/reports/presentation/screens/teacher_reports_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<SessionState>(ref.read(sessionProvider));
  ref.listen<SessionState>(sessionProvider, (_, next) => refresh.value = next);

  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) =>
        _guard(ref.read(sessionProvider), state.matchedLocation),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.deviceBlocked,
        builder: (_, __) => const DeviceBindingScreen(),
      ),

      StatefulShellRoute.indexedStack(
        builder: (_, __, navigationShell) =>
            StudentShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.studentHome,
                builder: (_, __) => const StudentHomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                builder: (_, __) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (_, __) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.teacherHome,
        builder: (_, __) => const TeacherHomeScreen(),
      ),
            GoRoute(
        path: AppRoutes.teacherProfile,
        builder: (_, __) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.sessionQrPattern,
        builder: (_, state) {
          final extra = state.extra;
          return SessionQrScreen(
            sessionId: state.pathParameters['id']!,
            title: extra is ClassSession ? extra.moduleName : null,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.sessionDetailPattern,
        builder: (_, state) {
          final extra = state.extra;
          return SessionMonitorScreen(
            sessionId: state.pathParameters['id']!,
            title: extra is ClassSession ? extra.moduleName : null,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.scan,
        builder: (_, __) => const QrScannerScreen(),
      ),
      GoRoute(
        path: AppRoutes.manualCode,
        builder: (_, __) => const ManualCodeScreen(),
      ),
      GoRoute(
        path: AppRoutes.offlineQueue,
        builder: (_, __) => const OfflineQueueScreen(),
      ),
      GoRoute(
        path: AppRoutes.newJustification,
        builder: (_, state) {
          final item = state.extra;
          return item is HistoryItem
              ? JustificationFormScreen(item: item)
              : const PlaceholderPage(title: 'Justificación no disponible');
        },
      ),
            GoRoute(
        path: AppRoutes.justificationInbox,
        builder: (_, __) => const JustificationInboxScreen(),
      ),
      GoRoute(
        path: AppRoutes.justificationReviewPattern,
        builder: (_, state) {
          final extra = state.extra;
          return extra is JustificationReview
              ? JustificationReviewScreen(item: extra)
              : const PlaceholderPage(title: 'Justificación no disponible');
        },
      ),
            GoRoute(
        path: AppRoutes.teacherReports,
        builder: (_, __) => const TeacherReportsScreen(),
      ),
      GoRoute(
        path: AppRoutes.moduleReportPattern,
        builder: (_, state) {
          final extra = state.extra;
          return extra is ModuleReportArgs
              ? ModuleReportScreen(args: extra)
              : const PlaceholderPage(title: 'Reporte no disponible');
        },
      ),
      GoRoute(
        path: AppRoutes.justificationsReport,
        builder: (_, __) => const JustificationsReportScreen(),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });

  return router;
});

String? _guard(SessionState session, String location) {
  switch (session.status) {
    case SessionStatus.unknown:
      return location == AppRoutes.splash ? null : AppRoutes.splash;
    case SessionStatus.deviceBlocked:
      return location == AppRoutes.deviceBlocked
          ? null
          : AppRoutes.deviceBlocked;
    case SessionStatus.unauthenticated:
      return location == AppRoutes.login ? null : AppRoutes.login;
    case SessionStatus.authenticated:
      final home = AppRoutes.homeFor(session.role);
      final isPublic = location == AppRoutes.splash ||
          location == AppRoutes.login ||
          location == AppRoutes.deviceBlocked;
      if (isPublic || !AppRoutes.isAllowed(session.role, location)) {
        return home;
      }
      return null;
  }
}