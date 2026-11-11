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
      GoRoute(
        path: AppRoutes.studentHome,
        builder: (_, __) => const PlaceholderPage(title: 'Inicio estudiante'),
      ),
      GoRoute(
        path: AppRoutes.teacherHome,
        builder: (_, __) => const PlaceholderPage(title: 'Inicio docente'),
      ),
      GoRoute(
        path: AppRoutes.history,
        builder: (_, __) => const PlaceholderPage(title: 'Historial'),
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
        builder: (_, __) => const PlaceholderPage(title: 'Nueva justificación'),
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