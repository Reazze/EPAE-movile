import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_client.dart';
import '../../core/network/network_info.dart';
import 'data/datasources/justification_remote_datasource.dart';
import 'data/repositories/justification_repository_impl.dart';
import 'data/datasources/justification_review_remote_datasource.dart';
import 'data/repositories/justification_review_repository_impl.dart';
import 'domain/repositories/justification_review_repository.dart';
import 'domain/usecases/fetch_justification_attachment_usecase.dart';
import 'domain/usecases/get_justification_inbox_usecase.dart';
import 'domain/usecases/review_justification_usecase.dart';
import 'domain/repositories/justification_repository.dart';
import 'domain/usecases/create_justification_usecase.dart';

final justificationRemoteDataSourceProvider =
    Provider<JustificationRemoteDataSource>((ref) {
  return JustificationRemoteDataSource(ref.watch(dioProvider));
});

final justificationRepositoryProvider = Provider<JustificationRepository>((ref) {
  return JustificationRepositoryImpl(
    ref.watch(justificationRemoteDataSourceProvider),
    ref.watch(networkInfoProvider),
  );
});

final createJustificationUseCaseProvider =
    Provider<CreateJustificationUseCase>((ref) {
  return CreateJustificationUseCase(ref.watch(justificationRepositoryProvider));
});
final justificationReviewRemoteDataSourceProvider =
    Provider<JustificationReviewRemoteDataSource>((ref) {
  return JustificationReviewRemoteDataSource(ref.watch(dioProvider));
});

final justificationReviewRepositoryProvider =
    Provider<JustificationReviewRepository>((ref) {
  return JustificationReviewRepositoryImpl(
    ref.watch(justificationReviewRemoteDataSourceProvider),
  );
});

final getJustificationInboxUseCaseProvider =
    Provider<GetJustificationInboxUseCase>((ref) {
  return GetJustificationInboxUseCase(
    ref.watch(justificationReviewRepositoryProvider),
  );
});

final reviewJustificationUseCaseProvider =
    Provider<ReviewJustificationUseCase>((ref) {
  return ReviewJustificationUseCase(
    ref.watch(justificationReviewRepositoryProvider),
  );
});

final fetchJustificationAttachmentUseCaseProvider =
    Provider<FetchJustificationAttachmentUseCase>((ref) {
  return FetchJustificationAttachmentUseCase(
    ref.watch(justificationReviewRepositoryProvider),
  );
});