import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/router/session_state.dart';
import '../../attendance_providers.dart';
import '../../domain/entities/sync_summary.dart';

class SyncState extends Equatable {
  const SyncState({this.isSyncing = false, this.lastSummary, this.lastFailure});

  final bool isSyncing;
  final SyncSummary? lastSummary;
  final Failure? lastFailure;

  @override
  List<Object?> get props => [isSyncing, lastSummary, lastFailure];
}

class SyncCoordinator extends Notifier<SyncState> {
  @override
  SyncState build() {
    ref.listen<AsyncValue<bool>>(connectivityProvider, (_, next) {
      if (next.valueOrNull ?? false) unawaited(sync());
    });

    ref.listen<SessionState>(sessionProvider, (previous, next) {
      final becameAuthenticated =
          next.status == SessionStatus.authenticated &&
              previous?.status != SessionStatus.authenticated;
      if (becameAuthenticated) unawaited(sync());
    });

    final timer = Timer.periodic(
      AppConfig.syncRetryInterval,
      (_) => unawaited(sync()),
    );
    ref.onDispose(timer.cancel);

    return const SyncState();
  }

  Future<void> sync() async {
    if (state.isSyncing) return;
    if (ref.read(sessionProvider).status != SessionStatus.authenticated) return;

    state = const SyncState(isSyncing: true);
    final result = await ref.read(syncOfflineAttendanceUseCaseProvider)();

    result.fold(
      (failure) {
        if (failure is DeviceMismatchFailure) {
          ref.read(sessionProvider.notifier).deviceBlocked();
        }
        state = SyncState(lastFailure: failure);
      },
      (summary) => state = SyncState(lastSummary: summary),
    );
  }
}

final syncCoordinatorProvider =
    NotifierProvider<SyncCoordinator, SyncState>(SyncCoordinator.new);