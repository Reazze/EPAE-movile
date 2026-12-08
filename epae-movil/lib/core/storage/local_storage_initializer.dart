import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_config.dart';

Future<void> initLocalStorage(FlutterSecureStorage secureStorage) async {
  await Hive.initFlutter();
  final cipher = HiveAesCipher(await _loadOrCreateKey(secureStorage));

  try {
    await Hive.openBox<String>(
      AppConfig.offlineQueueBox,
      encryptionCipher: cipher,
    );
  } catch (_) {
    // Clave perdida o caja corrupta: se recrea vacía.
    await Hive.deleteBoxFromDisk(AppConfig.offlineQueueBox);
    await Hive.openBox<String>(
      AppConfig.offlineQueueBox,
      encryptionCipher: cipher,
    );
  }
    await Hive.openBox<String>(AppConfig.settingsBox);
}

Future<List<int>> _loadOrCreateKey(FlutterSecureStorage storage) async {
  final stored = await storage.read(key: AppConfig.hiveKeyStorageName);
  if (stored != null && stored.isNotEmpty) return base64Decode(stored);

  final key = Hive.generateSecureKey();
  await storage.write(
    key: AppConfig.hiveKeyStorageName,
    value: base64Encode(key),
  );
  return key;
}