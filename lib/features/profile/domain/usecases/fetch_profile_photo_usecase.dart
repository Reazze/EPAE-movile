import 'dart:typed_data';

import '../../../../core/errors/failures.dart';
import '../repositories/profile_repository.dart';

class FetchProfilePhotoUseCase {
  const FetchProfilePhotoUseCase(this._repository);

  final ProfileRepository _repository;

  FutureEither<Uint8List> call() => _repository.fetchPhoto();
}