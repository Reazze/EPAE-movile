import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/router/session_failure_handler.dart';
import '../../domain/entities/qr_token.dart';
import '../../session_providers.dart';

class QrDisplayState extends Equatable {
  const QrDisplayState({
    this.token,
    this.remaining = Duration.zero,
    this.total = Duration.zero,
    this.failure,
  });

  final QrToken? token;
  final Duration remaining;
  final Duration total;
  final Failure? failure;

  double get progress => total.inMilliseconds == 0
      ? 0
      : (remaining.inMilliseconds / total.inMilliseconds)
          .clamp(0.0, 1.0)
          .toDouble();

  QrDisplayState copyWith({
    Duration? remaining,
    Failure? failure,
    bool clearToken = false,
  }) {
    return QrDisplayState(
      token: clearToken ? null : token,
      remaining: remaining ?? this.remaining,
      total: total,
      failure: failure ?? this.failure,
    );
  }

  @override
  List<Object?> get props => [token, remaining, total, failure];
}

class QrDisplayController
    extends AutoDisposeFamilyNotifier<QrDisplayState, String> {
  static const _tick = Duration(milliseconds: 500);
  static const _prefetchLead = Duration(seconds: 3);
  static const _retryDelay = Duration(seconds: 3);

  final Stopwatch _clock = Stopwatch();
  Duration _validFor = Duration.zero;
  DateTime? _lastAttempt;
  bool _fetching = false;
  bool _disposed = false;

  @override
  QrDisplayState build(String arg) {
    final timer = Timer.periodic(_tick, (_) => _onTick());
    ref.onDispose(() {
      _disposed = true;
      timer.cancel();
      _clock.stop();
    });

    unawaited(Future<void>.microtask(_fetch));
    return const QrDisplayState();
  }

  void _onTick() {
    if (state.token == null) {
      unawaited(_fetch());
      return;
    }

    final remaining = _validFor - _clock.elapsed;
    if (remaining <= Duration.zero) {
      state = state.copyWith(clearToken: true, remaining: Duration.zero);
    } else {
      state = state.copyWith(remaining: remaining);
    }

    if (remaining <= _prefetchLead) unawaited(_fetch());
  }

  Future<void> _fetch() async {
    if (_fetching || _disposed) return;

    final last = _lastAttempt;
    if (last != null && DateTime.now().difference(last) < _retryDelay) return;

    _fetching = true;
    _lastAttempt = DateTime.now();

    final result = await ref.read(fetchQrTokenUseCaseProvider)(arg);
    _fetching = false;
    if (_disposed) return;

    result.fold(
      (failure) {
        ref.handleSessionFailure(failure);
        state = state.copyWith(failure: failure);
      },
      (token) {
        _validFor = token.validFor;
        _clock
          ..reset()
          ..start();
        state = QrDisplayState(
          token: token,
          remaining: token.validFor,
          total: token.validFor,
        );
      },
    );
  }
}

final qrDisplayControllerProvider = NotifierProvider.autoDispose
    .family<QrDisplayController, QrDisplayState, String>(
  QrDisplayController.new,
);