import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../attendance_providers.dart';

final pendingCountProvider = StreamProvider<int>((ref) {
  return ref.watch(watchPendingCountUseCaseProvider)();
});