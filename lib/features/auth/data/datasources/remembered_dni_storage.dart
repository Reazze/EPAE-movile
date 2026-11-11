import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/utils/secure_storage_provider.dart';

class RememberedDniStorage {
  const RememberedDniStorage(this._storage);

  static const _key = 'remembered_dni';

  final FlutterSecureStorage _storage;

  Future<String?> read() async {
    try {
      return await _storage.read(key: _key);
    } catch (_) {
      return null;
    }
  }

  Future<void> save(String dni) async {
    try {
      await _storage.write(key: _key, value: dni);
    } catch (_) {
      // Conveniencia opcional: un fallo no debe bloquear el login.
    }
  }

  Future<void> clear() async {
    try {
      await _storage.delete(key: _key);
    } catch (_) {
      // Ídem.
    }
  }
}

final rememberedDniStorageProvider = Provider<RememberedDniStorage>((ref) {
  return RememberedDniStorage(ref.watch(secureStorageProvider));
});