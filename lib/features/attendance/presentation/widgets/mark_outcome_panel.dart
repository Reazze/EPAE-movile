import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/mark_result.dart';
import 'attendance_result_card.dart';

class MarkOutcomePanel extends StatelessWidget {
  const MarkOutcomePanel({
    required this.state,
    required this.onDone,
    required this.onRetry,
    this.onOpenSettings,
    super.key,
  });

  final AsyncValue<MarkResult?> state;
  final VoidCallback onDone;
  final VoidCallback onRetry;
  final VoidCallback? onOpenSettings;

  @override
  Widget build(BuildContext context) {
    if (state.isLoading) return const _LoadingCard();

    final error = state.error;
    if (error is Failure) {
      return AttendanceFailureCard(
        failure: error,
        onDone: onRetry,
        onOpenSettings: onOpenSettings,
      );
    }

    final result = state.valueOrNull;
    if (result != null) {
      return AttendanceResultCard(result: result, onDone: onDone);
    }

    return const SizedBox.shrink();
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 44,
            height: 44,
            child: CircularProgressIndicator(strokeWidth: 3.5),
          ),
          const SizedBox(height: 20),
          Text(
            'Validando ubicación y código…',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}