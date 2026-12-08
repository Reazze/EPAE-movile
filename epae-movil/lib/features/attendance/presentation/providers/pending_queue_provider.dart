import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../attendance_providers.dart';
import '../../domain/entities/pending_attendance.dart';
import 'pending_count_provider.dart';
import 'sync_coordinator.dart';

final pendingQueueProvider =
    FutureProvider.autoDispose<List<PendingAttendance>>((ref) async {
  ref
    ..watch(pendingCountProvider)
    ..watch(syncCoordinatorProvider);

  final result = await ref.watch(getPendingQueueUseCaseProvider)();
  return result.fold((failure) => throw failure, (items) => items);
});