import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/router/session_failure_handler.dart';
import '../../profile_providers.dart';
import 'profile_provider.dart';

final profilePhotoProvider = FutureProvider.autoDispose<Uint8List?>((ref) async {
  final profile = await ref.watch(profileProvider.future);
  if (!profile.hasPhoto) return null;

  final result = await ref.watch(fetchProfilePhotoUseCaseProvider)();
  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (bytes) => bytes,
  );
});

class ProfilePhotoController extends AutoDisposeAsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// Devuelve el `Failure` si falla; `null` si se actualizó.
  Future<Failure?> upload(String path) =>
      _run(() => ref.read(updateProfilePhotoUseCaseProvider)(path));

  Future<Failure?> remove() =>
      _run(() => ref.read(removeProfilePhotoUseCaseProvider)());

  Future<Failure?> _run(FutureEither<Unit> Function() action) async {
    if (state.isLoading) return null;
    final keepAlive = ref.keepAlive();
    state = const AsyncLoading();

    try {
      final result = await action();
      return result.fold<Failure?>(
        (failure) {
          ref.handleSessionFailure(failure);
          state = AsyncError(failure, StackTrace.current);
          return failure;
        },
        (_) {
          state = const AsyncData(null);
          ref.invalidate(profileProvider);
          return null;
        },
      );
    } finally {
      keepAlive.close();
    }
  }
}

final profilePhotoControllerProvider =
    AsyncNotifierProvider.autoDispose<ProfilePhotoController, void>(
  ProfilePhotoController.new,
);