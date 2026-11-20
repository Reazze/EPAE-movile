import 'dart:io';

import 'package:fpdart/fpdart.dart';

import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/error_interceptor.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/justification.dart';
import '../../domain/repositories/justification_repository.dart';
import '../datasources/justification_remote_datasource.dart';

class JustificationRepositoryImpl implements JustificationRepository {
  const JustificationRepositoryImpl(this._remote, this._network);

  static const Set<String> _allowedExtensions = {'jpg', 'jpeg', 'png'};

  final JustificationRemoteDataSource _remote;
  final NetworkInfo _network;

  @override
  FutureEither<Justification> createJustification({
    required String attendanceId,
    required String reason,
    String? attachmentPath,
  }) async {
    try {
      if (attachmentPath != null) await _validateAttachment(attachmentPath);

      if (!await _network.isConnected) {
        return left(
          const NetworkFailure(
            'Necesitas conexión a internet para enviar una justificación.',
          ),
        );
      }

      return right(
        await _remote.create(
          attendanceId: attendanceId,
          reason: reason,
          attachmentPath: attachmentPath,
        ),
      );
    } catch (e) {
      return left(mapExceptionToFailure(unwrapException(e)));
    }
  }

  Future<void> _validateAttachment(String path) async {
    final file = File(path);

    if (!await file.exists()) {
      throw const ValidationException('No se encontró el archivo adjunto.');
    }
    if (!_allowedExtensions.contains(path.split('.').last.toLowerCase())) {
      throw const ValidationException('El adjunto debe ser una imagen JPG o PNG.');
    }
    if (await file.length() > AppConfig.maxAttachmentBytes) {
      throw const ValidationException('La imagen supera los 5 MB permitidos.');
    }
  }
}