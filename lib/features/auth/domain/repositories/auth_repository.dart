import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/auth_session.dart';

abstract interface class AuthRepository {
  FutureEither<AuthSession> login({
    required String dni,
    required String password,
  });

  FutureEither<AuthSession?> restoreSession();

  FutureEither<Unit> logout();
}