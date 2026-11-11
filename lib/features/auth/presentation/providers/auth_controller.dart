import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_config.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/router/session_state.dart';
import '../../auth_providers.dart';
import '../../domain/entities/auth_session.dart';

class AuthController extends AsyncNotifier<AuthSession?> {
  @override
  Future<AuthSession?> build() async {
    final minDelay = Future<void>.delayed(AppConfig.minSplashDuration);
    final result = await ref.read(restoreSessionUseCaseProvider)();
    await minDelay;

    return result.fold(
      (failure) {
        if (failure is DeviceMismatchFailure) {
          ref.read(sessionProvider.notifier).deviceBlocked();
        } else {
          ref.read(sessionProvider.notifier).signOut();
        }
        return null;
      },
      (session) {
        _applySession(session);
        return session;
      },
    );
  }

  Future<void> login({required String dni, required String password}) async {
    if (state.isLoading) return;
    state = const AsyncLoading();

    final result = await ref.read(loginUseCaseProvider)(
      dni: dni,
      password: password,
    );

    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        if (failure is DeviceMismatchFailure) {
          ref.read(sessionProvider.notifier).deviceBlocked();
        }
      },
      (session) {
        state = AsyncData(session);
        _applySession(session);
      },
    );
  }

  Future<void> logout() async {
    await ref.read(logoutUseCaseProvider)();
    ref.read(sessionProvider.notifier).signOut();
    state = const AsyncData(null);
  }

  void _applySession(AuthSession? session) {
    final notifier = ref.read(sessionProvider.notifier);
    if (session == null) {
      notifier.signOut();
    } else {
      notifier.authenticated(session.user.role);
    }
  }
}

final authControllerProvider =
    AsyncNotifierProvider<AuthController, AuthSession?>(AuthController.new);