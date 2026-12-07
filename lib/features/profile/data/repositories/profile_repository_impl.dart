import 'dart:io';
import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';

import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remote, this._network);

  static const Set<String> _allowedExtensions = {'jpg', 'jpeg', 'png'};

  final ProfileRemoteDataSource _remote;
  final NetworkInfo _network;

  FutureEither<T> _guard<T>(Future<T> Function() action) async {
    try {
      return right(await action());
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  Future<void> _requireConnection() async {
    if (!await _network.isConnected) {
      throw const NetworkException(
        'Necesitas conexión a internet para actualizar tu foto.',
      );
    }
  }

  Future<void> _validatePhoto(String path) async {
    final file = File(path);

    if (!await file.exists()) {
      throw const ValidationException('No se encontró la imagen seleccionada.');
    }
    if (!_allowedExtensions.contains(path.split('.').last.toLowerCase())) {
      throw const ValidationException('La foto debe ser una imagen JPG o PNG.');
    }
    if (await file.length() > AppConfig.maxProfilePhotoBytes) {
      throw const ValidationException('La foto supera los 2 MB permitidos.');
    }
  }

  @override
  FutureEither<UserProfile> getProfile() => _guard(_remote.getProfile);

  @override
  FutureEither<Uint8List> fetchPhoto() => _guard(_remote.fetchPhoto);

  @override
  FutureEither<Unit> uploadPhoto(String path) => _guard(() async {
        await _validatePhoto(path);
        await _requireConnection();
        await _remote.uploadPhoto(path);
        return unit;
      });

  @override
  FutureEither<Unit> removePhoto() => _guard(() async {
        await _requireConnection();
        await _remote.removePhoto();
        return unit;
      });
}