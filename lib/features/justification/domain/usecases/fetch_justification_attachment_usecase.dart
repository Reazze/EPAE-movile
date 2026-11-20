import 'dart:typed_data';

import '../../../../core/errors/failures.dart';
import '../repositories/justification_review_repository.dart';

class FetchJustificationAttachmentUseCase {
  const FetchJustificationAttachmentUseCase(this._repository);

  final JustificationReviewRepository _repository;

  FutureEither<Uint8List> call(String id) => _repository.fetchAttachment(id);
}