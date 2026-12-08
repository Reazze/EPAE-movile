import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_client.dart';
import '../../core/network/network_info.dart';
import 'data/datasources/profile_remote_datasource.dart';
import 'data/repositories/profile_repository_impl.dart';
import 'domain/repositories/profile_repository.dart';
import 'domain/usecases/fetch_profile_photo_usecase.dart';
import 'domain/usecases/get_profile_usecase.dart';
import 'domain/usecases/remove_profile_photo_usecase.dart';
import 'domain/usecases/update_profile_photo_usecase.dart';

final profileRemoteDataSourceProvider = Provider<ProfileRemoteDataSource>((ref) {
  return ProfileRemoteDataSource(ref.watch(dioProvider));
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl(
    ref.watch(profileRemoteDataSourceProvider),
    ref.watch(networkInfoProvider),
  );
});

final getProfileUseCaseProvider = Provider<GetProfileUseCase>((ref) {
  return GetProfileUseCase(ref.watch(profileRepositoryProvider));
});

final fetchProfilePhotoUseCaseProvider = Provider<FetchProfilePhotoUseCase>((ref) {
  return FetchProfilePhotoUseCase(ref.watch(profileRepositoryProvider));
});

final updateProfilePhotoUseCaseProvider = Provider<UpdateProfilePhotoUseCase>((ref) {
  return UpdateProfilePhotoUseCase(ref.watch(profileRepositoryProvider));
});

final removeProfilePhotoUseCaseProvider = Provider<RemoveProfilePhotoUseCase>((ref) {
  return RemoveProfilePhotoUseCase(ref.watch(profileRepositoryProvider));
});