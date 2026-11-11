import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote, this._local);

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  @override
  FutureEither<AuthSession> login({
    required String dni,
    required String password,
  }) async {
    try {
      final result = await _remote.login(dni: dni, password: password);
      await _local.saveSession(
        accessToken: result.accessToken,
        refreshToken: result.refreshToken,
        user: result.user,
      );
      return right(
        AuthSession(user: result.user, deviceJustBound: result.deviceJustBound),
      );
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  FutureEither<AuthSession?> restoreSession() async {
    try {
      if (!await _local.hasSession()) return right(null);

      try {
        final user = await _remote.me();
        await _local.cacheUser(user);
        return right(AuthSession(user: user));
      } catch (e) {
        final error = unwrapException(e);

        if (error is UnauthorizedException) {
          await _local.clear();
          return right(null);
        }
        if (error is NetworkException || error is TimeoutAppException) {
          final cached = await _local.readUser();
          if (cached != null) return right(AuthSession(user: cached));
        }
        return left(mapExceptionToFailure(error));
      }
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  FutureEither<Unit> logout() async {
    try {
      await _remote.logout();
    } catch (_) {
      // Cierre remoto "best effort": la sesión local se limpia siempre.
    }

    try {
      await _local.clear();
      return right(unit);
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }
}