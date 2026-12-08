import '../../../../core/errors/failures.dart';
import '../entities/qr_token.dart';
import '../repositories/session_repository.dart';

class FetchQrTokenUseCase {
  const FetchQrTokenUseCase(this._repository);

  final SessionRepository _repository;

  FutureEither<QrToken> call(String sessionId) =>
      _repository.fetchQrToken(sessionId);
}