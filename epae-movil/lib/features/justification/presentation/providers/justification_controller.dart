import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/router/session_failure_handler.dart';
import '../../../dashboard/presentation/providers/history_controller.dart';
import '../../domain/entities/justification.dart';
import '../../justification_providers.dart';

class JustificationController
    extends AutoDisposeAsyncNotifier<Justification?> {
  bool _busy = false;

  @override
  FutureOr<Justification?> build() => null;

  Future<void> submit({
    required String attendanceId,
    required String reason,
    String? attachmentPath,
  }) async {
    if (_busy) return;
    _busy = true;
    final keepAlive = ref.keepAlive();
    state = const AsyncLoading();

    try {
      final result = await ref.read(createJustificationUseCaseProvider)(
        attendanceId: attendanceId,
        reason: reason,
        attachmentPath: attachmentPath,
      );

      result.fold(
        (failure) {
          state = AsyncError(failure, StackTrace.current);
          ref.handleSessionFailure(failure);
        },
        (justification) {
          state = AsyncData(justification);
          ref.invalidate(historyControllerProvider);
        },
      );
    } finally {
      _busy = false;
      keepAlive.close();
    }
  }
}

final justificationControllerProvider = AsyncNotifierProvider.autoDispose<
    JustificationController, Justification?>(JustificationController.new);