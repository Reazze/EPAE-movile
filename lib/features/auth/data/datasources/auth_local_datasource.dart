import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/auth_token_storage.dart';
import '../models/user_model.dart';

class AuthLocalDataSource {
  const AuthLocalDataSource(this._tokens, this._storage);

  static const _userKey = 'cached_user';

  final AuthTokenStorage _tokens;
  final FlutterSecureStorage _storage;

  Future<bool> hasSession() => _tokens.hasSession();

  Future<void> saveSession({
    required String accessToken,
    required UserModel user,
    String? refreshToken,
  }) async {
    try {
      await _tokens.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
      await cacheUser(user);
    } catch (_) {
      throw const CacheException('No se pudo guardar la sesión.');
    }
  }

  Future<void> cacheUser(UserModel user) async {
    await _storage.write(key: _userKey, value: jsonEncode(user.toJson()));
  }

  Future<UserModel?> readUser() async {
    try {
      final raw = await _storage.read(key: _userKey);
      if (raw == null) return null;
      return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> clear() async {
    try {
      await _tokens.clear();
      await _storage.delete(key: _userKey);
    } catch (_) {
      throw const CacheException('No se pudo cerrar la sesión local.');
    }
  }
}