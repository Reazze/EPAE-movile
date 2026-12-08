import 'package:flutter/material.dart';

import '../errors/failures.dart';

String failureMessage(Failure failure) {
  if (failure is ValidationFailure && failure.fieldErrors.isNotEmpty) {
    return failure.fieldErrors.values.first.first;
  }
  return failure.message;
}

class ErrorBanner extends StatelessWidget {
  const ErrorBanner({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: error.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: error),
          const SizedBox(width: 10),
          Expanded(child: Text(message, style: TextStyle(color: error))),
        ],
      ),
    );
  }
}