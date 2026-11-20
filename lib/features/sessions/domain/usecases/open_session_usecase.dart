import '../../../../core/errors/failures.dart';
import '../entities/class_session.dart';
import '../repositories/session_repository.dart';

class OpenSessionUseCase {
  const OpenSessionUseCase(this._repository);

  final SessionRepository _repository;

  FutureEither<ClassSession> call(String id) => _repository.openSession(id);
}