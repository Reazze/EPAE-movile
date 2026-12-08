import '../../../../core/network/json_utils.dart';
import '../../domain/entities/qr_token.dart';

abstract final class QrTokenModel {
  static QrToken fromJson(Map<String, dynamic> json) {
    final data = unwrapData(json);

    final ttlSeconds = (data['ttl_seconds'] as num?)?.toInt();
    final Duration validFor;
    if (ttlSeconds != null) {
      validFor = Duration(seconds: ttlSeconds);
    } else {
      final expiresAt = DateTime.parse(data['expires_at'] as String);
      final serverTime = DateTime.parse(data['server_time'] as String);
      validFor = expiresAt.difference(serverTime);
    }

    return QrToken(
      value: data['token'] as String,
      manualCode: data['manual_code'] as String?,
      validFor: Duration(
        milliseconds: validFor.inMilliseconds.clamp(1000, 120000).toInt(),
      ),
    );
  }
}