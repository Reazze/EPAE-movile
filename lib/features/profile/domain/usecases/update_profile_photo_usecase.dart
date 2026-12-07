import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/profile_repository.dart';

class UpdateProfilePhotoUseCase {
  const UpdateProfilePhotoUseCase(this._repository);

  final ProfileRepository _repository;

  FutureEither<Unit> call(String path) async {
    if (path.trim().isEmpty) {
      return left(const ValidationFailure('Selecciona una imagen.'));
    }
    return _repository.uploadPhoto(path);
  }
}