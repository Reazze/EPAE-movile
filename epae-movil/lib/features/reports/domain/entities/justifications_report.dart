import 'package:equatable/equatable.dart';

import '../../../justification/domain/entities/justification_review.dart';
import '../../../justification/domain/entities/justification_status.dart';

class JustificationsReport extends Equatable {
  const JustificationsReport({
    required this.from,
    required this.to,
    required this.items,
  });

  final DateTime from;
  final DateTime to;
  final List<JustificationReview> items;

  int get approvedCount =>
      items.where((j) => j.status == JustificationStatus.approved).length;
  int get rejectedCount =>
      items.where((j) => j.status == JustificationStatus.rejected).length;

  @override
  List<Object?> get props => [from, to, items];
}
