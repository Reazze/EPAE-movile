import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_profile.dart';

abstract interface class ProfileRepository {
  FutureEither<UserProfile> getProfile();

  FutureEither<Uint8List> fetchPhoto();

  FutureEither<Unit> uploadPhoto(String path);

  FutureEither<Unit> removePhoto();
}