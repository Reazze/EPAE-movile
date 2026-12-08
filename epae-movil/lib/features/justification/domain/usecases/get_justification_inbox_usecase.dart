import '../../../../core/errors/failures.dart';
import '../entities/justification_review.dart';
import '../entities/justification_status.dart';
import '../repositories/justification_review_repository.dart';

class GetJustificationInboxUseCase {
  const GetJustificationInboxUseCase(this._repository);

  final JustificationReviewRepository _repository;

  FutureEither<List<JustificationReview>> call(JustificationStatus status) =>
      _repository.getInbox(status);
}