import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../errors/failures.dart';
import 'session_state.dart';

extension SessionFailureHandler on Ref {
  void handleSessionFailure(Failure failure) {
    if (failure is DeviceMismatchFailure) {
      read(sessionProvider.notifier).deviceBlocked();
    }
  }
}