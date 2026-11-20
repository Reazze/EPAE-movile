import '../../domain/entities/justification_status.dart';

abstract final class JustificationStatusMapper {
  /// `null` si el valor es nulo o desconocido.
  static JustificationStatus? fromApi(String? value) =>
      switch (value?.toUpperCase()) {
        'PENDING' => JustificationStatus.pending,
        'APPROVED' => JustificationStatus.approved,
        'REJECTED' => JustificationStatus.rejected,
        _ => null,
      };
}