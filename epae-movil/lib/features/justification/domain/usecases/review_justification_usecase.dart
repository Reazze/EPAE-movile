import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/justification_review.dart';
import '../entities/review_decision.dart';
import '../repositories/justification_review_repository.dart';

class ReviewJustificationUseCase {
  const ReviewJustificationUseCase(this._repository);

  static const int minRejectCommentLength = 5;
  static const int maxCommentLength = 300;

  final JustificationReviewRepository _repository;

  FutureEither<JustificationReview> call({
    required String id,
    required ReviewDecision decision,
    String? comment,
  }) async {
    final cleaned = comment?.trim() ?? '';

    if (decision == ReviewDecision.reject &&
        cleaned.length < minRejectCommentLength) {
      return left(
        const ValidationFailure(
          'Indica el motivo del rechazo (mínimo $minRejectCommentLength caracteres).',
        ),
      );
    }
    if (cleaned.length > maxCommentLength) {
      return left(
        const ValidationFailure(
          'La observación no puede superar los $maxCommentLength caracteres.',
        ),
      );
    }

    return _repository.review(
      id: id,
      decision: decision,
      comment: cleaned.isEmpty ? null : cleaned,
    );
  }
}