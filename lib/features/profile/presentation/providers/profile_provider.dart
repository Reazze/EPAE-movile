import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/router/session_failure_handler.dart';
import '../../../auth/presentation/providers/current_user_provider.dart';
import '../../domain/entities/user_profile.dart';
import '../../profile_providers.dart';

final profileProvider = FutureProvider.autoDispose<UserProfile>((ref) async {
  ref.watch(currentUserProvider.select((user) => user?.id));

  final result = await ref.watch(getProfileUseCaseProvider)();

  return result.fold(
    (failure) {
      ref.handleSessionFailure(failure);
      throw failure;
    },
    (profile) => profile,
  );
});