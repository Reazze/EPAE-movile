import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/profile_repository.dart';

class RemoveProfilePhotoUseCase {
  const RemoveProfilePhotoUseCase(this._repository);

  final ProfileRepository _repository;

  FutureEither<Unit> call() => _repository.removePhoto();
}