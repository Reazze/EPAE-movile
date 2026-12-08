import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/user.dart';
import 'auth_controller.dart';

final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authControllerProvider).valueOrNull?.user;
});