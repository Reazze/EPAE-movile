import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:safe_device/safe_device.dart';

import '../constants/app_config.dart';
import '../errors/exceptions.dart';

class GeoPosition {
  const GeoPosition({
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    required this.timestamp,
  });

  final double latitude;
  final double longitude;
  final double accuracy;
  final DateTime timestamp;
}

class LocationService {
  const LocationService();

  /// Valida integridad del dispositivo. Lanza si es inseguro.
  Future<void> assertDeviceIntegrity() async {
    if (!kReleaseMode) return;

    final isRooted = await SafeDevice.isJailBroken;
    if (isRooted) throw const UntrustedDeviceException();

    final isReal = await SafeDevice.isRealDevice;
    if (!isReal) throw const UntrustedDeviceException('Emuladores no permitidos.');

    final isMock = await SafeDevice.isMockLocation;
    if (isMock) throw const MockLocationException();
  }

  Future<void> _ensurePermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationException(
        'Active el GPS del dispositivo.',
        code: 'GPS_DISABLED',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw const LocationException(
        'Permiso de ubicación denegado.',
        code: 'PERMISSION_DENIED',
      );
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationException(
        'Permiso de ubicación bloqueado. Habilítelo en Ajustes.',
        code: 'PERMISSION_DENIED_FOREVER',
      );
    }
  }

  Future<GeoPosition> getCurrentPosition() async {
    await assertDeviceIntegrity();
    await _ensurePermission();

    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: AppConfig.gpsTimeout,
      );

      if (kReleaseMode && position.isMocked) {
        throw const MockLocationException();
      }

      if (position.accuracy > AppConfig.maxGpsAccuracyMeters) {
        throw const LocationException(
          'Señal GPS débil. Acérquese a una ventana o al exterior.',
          code: 'LOW_ACCURACY',
        );
      }

      return GeoPosition(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        timestamp: position.timestamp,
      );
    } on TimeoutException {
      throw const LocationException(
        'No se pudo obtener la ubicación a tiempo.',
        code: 'GPS_TIMEOUT',
      );
    }
  }

  Future<void> openAppSettings() => Geolocator.openAppSettings();
}

final locationServiceProvider = Provider<LocationService>((ref) {
  return const LocationService();
});