import 'package:flutter/foundation.dart';
import 'package:safe_device/safe_device.dart';

import '../constants/app_config.dart';

class DeviceIntegrityService {
  const DeviceIntegrityService();

  Future<bool> isCompromised() async {
    if (!kReleaseMode || AppConfig.skipIntegrityCheck) return false;

    try {
      final rooted = await SafeDevice.isJailBroken;
      final real = await SafeDevice.isRealDevice;
      return rooted || !real;
    } catch (_) {
      return false;
    }
  }
}