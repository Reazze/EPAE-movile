import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/router/session_failure_handler.dart';
import '../../domain/entities/justification_review.dart';
import '../../domain/entities/justification_status.dart';
import '../../domain/entities/review_decision.dart';
import '../../justification_providers.dart';

final justificationInboxProvider = FutureProvider.autoDispose
    .family<List<JustificationReview>, JustificationStatus>((ref, status) async {
  final result = await ref.watch(getJustificationInboxUseCaseProvider)(status);

  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (items) => items,
  );
});

final pendingJustificationsCountProvider = Provider.autoDispose<int>((ref) {
  return ref
          .watch(justificationInboxProvider(JustificationStatus.pending))
          .valueOrNull
          ?.length ??
      0;
});

/// Solo en memoria: el adjunto nunca se escribe en disco.
final justificationAttachmentProvider =
    FutureProvider.autoDispose.family<Uint8List, String>((ref, id) async {
  final result = await ref.watch(fetchJustificationAttachmentUseCaseProvider)(id);

  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (bytes) => bytes,
  );
});

class JustificationReviewController extends AutoDisposeAsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// Devuelve el `Failure` si falla; `null` si se registró la decisión.
  Future<Failure?> review({
    required String id,
    required ReviewDecision decision,
    String? comment,
  }) async {
    if (state.isLoading) return null;
    final keepAlive = ref.keepAlive();
    state = const AsyncLoading();

    try {
      final result = await ref.read(reviewJustificationUseCaseProvider)(
        id: id,
        decision: decision,
        comment: comment,
      );

      return result.fold<Failure?>(
        (failure) {
          ref.handleSessionFailure(failure);
          state = AsyncError(failure, StackTrace.current);
          return failure;
        },
        (_) {
          state = const AsyncData(null);
          ref.invalidate(justificationInboxProvider);
          return null;
        },
      );
    } finally {
      keepAlive.close();
    }
  }
}

final justificationReviewControllerProvider =
    AsyncNotifierProvider.autoDispose<JustificationReviewController, void>(
  JustificationReviewController.new,
);