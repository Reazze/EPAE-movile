import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/router/session_failure_handler.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../domain/entities/session_attendance.dart';
import '../../domain/entities/session_status.dart';
import '../../session_providers.dart';

class SessionMonitorController
    extends AutoDisposeFamilyAsyncNotifier<SessionAttendance, String> {
  static const _pollInterval = Duration(seconds: 5);

  Timer? _timer;
  bool _fetching = false;
  bool _disposed = false;

  @override
  Future<SessionAttendance> build(String arg) async {
    ref.onDispose(() {
      _disposed = true;
      _timer?.cancel();
    });

    final first = await _load();
    if (first.session.status == SessionStatus.open) {
      _timer = Timer.periodic(_pollInterval, (_) => unawaited(_poll()));
    }
    return first;
  }

  Future<SessionAttendance> _load() async {
    final result = await ref.read(getSessionAttendanceUseCaseProvider)(arg);
    return result.fold(
      (failure) {
        ref.handleSessionFailure(failure);
        throw failure;
      },
      (data) => data,
    );
  }

  Future<void> _poll() async {
    if (_fetching || _disposed) return;
    _fetching = true;

    try {
      final result = await ref.read(getSessionAttendanceUseCaseProvider)(arg);
      if (_disposed) return;

      result.fold(
        ref.handleSessionFailure,
        (data) {
          state = AsyncData(data);
          if (data.session.status != SessionStatus.open) _timer?.cancel();
        },
      );
    } finally {
      _fetching = false;
    }
  }

  /// Devuelve el `Failure` si falla; `null` si se guardó.
  Future<Failure?> adjust({
    required String studentId,
    required AttendanceStatus status,
    required String reason,
  }) async {
    final keepAlive = ref.keepAlive();
    try {
      final result = await ref.read(adjustAttendanceUseCaseProvider)(
        sessionId: arg,
        studentId: studentId,
        status: status,
        reason: reason,
      );

      final failure = result.fold<Failure?>((f) => f, (_) => null);
      if (failure != null) {
        ref.handleSessionFailure(failure);
        return failure;
      }

      await _poll();
      return null;
    } finally {
      keepAlive.close();
    }
  }
}

final sessionMonitorControllerProvider = AsyncNotifierProvider.autoDispose
    .family<SessionMonitorController, SessionAttendance, String>(
  SessionMonitorController.new,
);