import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/router/session_failure_handler.dart';
import '../../domain/entities/class_session.dart';
import '../../session_providers.dart';
import 'today_sessions_provider.dart';

class SessionActionsController extends AutoDisposeAsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<Failure?> open(String id) =>
      _run(() => ref.read(openSessionUseCaseProvider)(id));

  Future<Failure?> close(String id) =>
      _run(() => ref.read(closeSessionUseCaseProvider)(id));

  Future<Failure?> _run(FutureEither<ClassSession> Function() action) async {
    if (state.isLoading) return null;
    final keepAlive = ref.keepAlive();
    state = const AsyncLoading();

    try {
      final result = await action();
      return result.fold(
        (failure) {
          ref.handleSessionFailure(failure);
          state = AsyncError(failure, StackTrace.current);
          return failure;
        },
        (_) {
          state = const AsyncData(null);
          ref.invalidate(todaySessionsProvider);
          return null;
        },
      );
    } finally {
      keepAlive.close();
    }
  }
}

final sessionActionsControllerProvider =
    AsyncNotifierProvider.autoDispose<SessionActionsController, void>(
  SessionActionsController.new,
);