import '../../../../core/errors/failures.dart';
import '../entities/class_session.dart';
import '../repositories/session_repository.dart';

class GetTodaySessionsUseCase {
  const GetTodaySessionsUseCase(this._repository);

  final SessionRepository _repository;

  FutureEither<List<ClassSession>> call() => _repository.getTodaySessions();
}