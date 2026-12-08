import '../../../../core/errors/failures.dart';
import '../entities/class_session.dart';
import '../repositories/session_repository.dart';

class CloseSessionUseCase {
  const CloseSessionUseCase(this._repository);

  final SessionRepository _repository;

  FutureEither<ClassSession> call(String id) => _repository.closeSession(id);
}