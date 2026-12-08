import 'package:equatable/equatable.dart';

class SyncSummary extends Equatable {
  const SyncSummary({
    required this.synced,
    required this.failed,
    required this.remaining,
  });

  const SyncSummary.empty() : this(synced: 0, failed: 0, remaining: 0);

  final int synced;
  final int failed;
  final int remaining;

  @override
  List<Object?> get props => [synced, failed, remaining];
}