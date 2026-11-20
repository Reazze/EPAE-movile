import 'dart:typed_data';

import '../../../../core/errors/failures.dart';
import '../entities/justification_review.dart';
import '../entities/justification_status.dart';
import '../entities/review_decision.dart';

abstract interface class JustificationReviewRepository {
  FutureEither<List<JustificationReview>> getInbox(JustificationStatus status);

  FutureEither<JustificationReview> review({
    required String id,
    required ReviewDecision decision,
    String? comment,
  });

  FutureEither<Uint8List> fetchAttachment(String id);
}