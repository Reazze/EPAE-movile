import 'package:equatable/equatable.dart';

class QrPayload extends Equatable {
  const QrPayload._(this.value);

  static const int maxLength = 1024;
  static final RegExp _controlChars = RegExp(r'[\x00-\x1F\x7F]');

  final String value;

  /// Devuelve `null` si el valor no es un payload aceptable.
  static QrPayload? tryParse(String? raw) {
    final value = raw?.trim();
    if (value == null || value.isEmpty || value.length > maxLength) return null;
    if (_controlChars.hasMatch(value)) return null;
    return QrPayload._(value);
  }

  @override
  List<Object?> get props => [value];
}