import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

class CertificatePinning {
  const CertificatePinning(this.pins);

  /// Huellas separadas por coma: SHA-256 hexadecimal en minúsculas del SPKI.
  factory CertificatePinning.fromConfig(String raw) {
    final pins = raw
        .split(',')
        .map((pin) => pin.trim().toLowerCase())
        .where((pin) => pin.isNotEmpty)
        .toSet();
    return CertificatePinning(pins);
  }

  final Set<String> pins;

  bool get isEnabled => pins.isNotEmpty;

  void applyTo(Dio dio) {
    if (!isEnabled) return;

    dio.httpClientAdapter = IOHttpClientAdapter(
      validateCertificate: (certificate, host, port) {
        if (certificate == null) return false;
        final spki = _extractSpki(certificate.der);
        if (spki == null) return false;
        return pins.contains(sha256.convert(spki).toString());
      },
    );
  }

  static Uint8List? _extractSpki(Uint8List der) {
    try {
      final certificate = _Tlv.read(der, 0);
      final tbs = _Tlv.read(der, certificate.contentStart);

      var offset = tbs.contentStart;
      final first = _Tlv.read(der, offset);
      if (first.tag == 0xA0) {
        offset = first.end; // Versión explícita (v3).
      }

      // serialNumber, signature, issuer, validity, subject.
      for (var i = 0; i < 5; i++) {
        offset = _Tlv.read(der, offset).end;
      }

      final spki = _Tlv.read(der, offset);
      return Uint8List.sublistView(der, spki.start, spki.end);
    } catch (_) {
      return null;
    }
  }
}

class _Tlv {
  const _Tlv(this.tag, this.start, this.contentStart, this.end);

  final int tag;
  final int start;
  final int contentStart;
  final int end;

  static _Tlv read(Uint8List data, int offset) {
    final tag = data[offset];
    var length = data[offset + 1];
    var header = 2;

    if (length & 0x80 != 0) {
      final byteCount = length & 0x7F;
      length = 0;
      for (var i = 0; i < byteCount; i++) {
        length = (length << 8) | data[offset + 2 + i];
      }
      header = 2 + byteCount;
    }

    return _Tlv(tag, offset, offset + header, offset + header + length);
  }
}