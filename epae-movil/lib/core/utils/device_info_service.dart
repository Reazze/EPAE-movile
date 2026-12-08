import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

import '../errors/exceptions.dart';
import 'secure_storage_provider.dart';

class DeviceInfoService {
  DeviceInfoService({
    required FlutterSecureStorage storage,
    DeviceInfoPlugin? plugin,
    Uuid? uuid,
  })  : _storage = storage,
        _plugin = plugin ?? DeviceInfoPlugin(),
        _uuid = uuid ?? const Uuid();

  static const String _uidKey = 'device_uid';

  final FlutterSecureStorage _storage;
  final DeviceInfoPlugin _plugin;
  final Uuid _uuid;

  String? _cachedUid;

  Future<String> getDeviceUid() async {
    if (_cachedUid != null) return _cachedUid!;
    try {
      var uid = await _storage.read(key: _uidKey);
      if (uid == null || uid.isEmpty) {
        uid = _uuid.v4();
        await _storage.write(key: _uidKey, value: uid);
      }
      return _cachedUid = uid;
    } catch (_) {
      throw const CacheException('No se pudo obtener el identificador del dispositivo.');
    }
  }

  Future<String> getDeviceModel() async {
    if (Platform.isAndroid) {
      final info = await _plugin.androidInfo;
      return '${info.manufacturer} ${info.model}';
    }
    if (Platform.isIOS) {
      final info = await _plugin.iosInfo;
      return info.utsname.machine;
    }
    return 'unknown';
  }

  String get platform => Platform.isAndroid ? 'android' : 'ios';
}

final deviceInfoServiceProvider = Provider<DeviceInfoService>((ref) {
  return DeviceInfoService(storage: ref.watch(secureStorageProvider));
});