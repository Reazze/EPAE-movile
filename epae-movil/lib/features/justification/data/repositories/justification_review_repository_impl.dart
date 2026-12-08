import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../domain/entities/justification_review.dart';
import '../../domain/entities/justification_status.dart';
import '../../domain/entities/review_decision.dart';
import '../../domain/repositories/justification_review_repository.dart';
import '../datasources/justification_review_remote_datasource.dart';

class JustificationReviewRepositoryImpl
    implements JustificationReviewRepository {
  const JustificationReviewRepositoryImpl(this._remote);

  final JustificationReviewRemoteDataSource _remote;

  FutureEither<T> _guard<T>(Future<T> Function() action) async {
    try {
      return right(await action());
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  @override
  FutureEither<List<JustificationReview>> getInbox(JustificationStatus status) =>
      _guard(() => _remote.getInbox(status));

  @override
  FutureEither<JustificationReview> review({
    required String id,
    required ReviewDecision decision,
    String? comment,
  }) =>
      _guard(() => _remote.review(id: id, decision: decision, comment: comment));

  @override
  FutureEither<Uint8List> fetchAttachment(String id) =>
      _guard(() => _remote.fetchAttachment(id));
}