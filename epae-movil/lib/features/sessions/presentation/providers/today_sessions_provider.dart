import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/router/session_failure_handler.dart';
import '../../domain/entities/class_session.dart';
import '../../session_providers.dart';

final todaySessionsProvider =
    FutureProvider.autoDispose<List<ClassSession>>((ref) async {
  final result = await ref.watch(getTodaySessionsUseCaseProvider)();

  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (sessions) => sessions,
  );
});