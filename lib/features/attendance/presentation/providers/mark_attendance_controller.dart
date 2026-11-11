import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/router/session_state.dart';
import '../../attendance_providers.dart';
import '../../domain/entities/mark_result.dart';
import '../../domain/entities/mark_source.dart';

class MarkAttendanceController extends AutoDisposeAsyncNotifier<MarkResult?> {
  bool _busy = false;

  @override
  FutureOr<MarkResult?> build() => null;

  Future<void> mark({
    required String rawPayload,
    required MarkSource source,
  }) async {
    if (_busy) return;
    _busy = true;
    final keepAlive = ref.keepAlive();
    state = const AsyncLoading();

    try {
      final result = await ref.read(markAttendanceUseCaseProvider)(
        rawPayload: rawPayload,
        source: source,
      );

      result.fold(
        (failure) {
          state = AsyncError(failure, StackTrace.current);
          if (failure is DeviceMismatchFailure) {
            ref.read(sessionProvider.notifier).deviceBlocked();
          }
        },
        (markResult) => state = AsyncData(markResult),
      );
    } finally {
      _busy = false;
      keepAlive.close();
    }
  }

  void reset() => state = const AsyncData(null);
}

final markAttendanceControllerProvider = AsyncNotifierProvider.autoDispose<
    MarkAttendanceController, MarkResult?>(MarkAttendanceController.new);