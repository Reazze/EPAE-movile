import '../../../../core/errors/failures.dart';
import '../entities/user_profile.dart';

abstract interface class ProfileRepository {
  FutureEither<UserProfile> getProfile();
}