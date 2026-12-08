import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/utils/name_utils.dart';
import '../../../../core/errors/error_banner.dart';
import '../../../attendance/presentation/widgets/attendance_status_ui.dart';
import '../../../dashboard/presentation/widgets/inline_error.dart';
import '../../domain/entities/justification_review.dart';
import '../../domain/entities/review_decision.dart';
import '../../domain/usecases/review_justification_usecase.dart';
import '../providers/justification_review_providers.dart';
import '../widgets/justification_status_chip.dart';

class JustificationReviewScreen extends ConsumerWidget {
  const JustificationReviewScreen({required this.item, super.key});

  final JustificationReview item;

  Future<void> _decide(
    BuildContext context,
    ReviewDecision decision,
  ) async {
    final done = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _DecisionSheet(item: item, decision: decision),
    );

    if (done != true || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          decision == ReviewDecision.approve
              ? 'Justificación aprobada.'
              : 'Justificación rechazada.',
        ),
      ),
    );
    context.pop();
  }

  void _openFullscreen(BuildContext context, Uint8List bytes) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: Stack(
          children: [
            Positioned.fill(
              child: InteractiveViewer(
                maxScale: 5,
                child: Image.memory(bytes, fit: BoxFit.contain),
              ),
            ),
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  color: Colors.white,
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final status = item.attendanceStatus;
    final dateFormat = DateFormat("EEEE d 'de' MMMM", 'es');

    return Scaffold(
      appBar: AppBar(title: const Text('Revisar justificación')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        titleCaseName(item.studentName),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    JustificationStatusChip(status: item.status),
                  ],
                ),
                Text('DNI ${item.studentDni}', style: theme.textTheme.bodySmall),
                const Divider(height: 24),
                Row(
                  children: [
                    Icon(status.icon, color: status.color, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${status.label} · ${item.moduleName}\n${dateFormat.format(item.sessionDate)}',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            title: 'Motivo del estudiante',
            child: Text(item.reason, style: theme.textTheme.bodyMedium),
          ),
          const SizedBox(height: 12),
          _Card(
            title: 'Certificado o documento',
            child: item.hasAttachment
                ? ref.watch(justificationAttachmentProvider(item.id)).when(
                      loading: () => const SizedBox(
                        height: 200,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (error, _) => InlineError(
                        error: error,
                        onRetry: () =>
                            ref.invalidate(justificationAttachmentProvider(item.id)),
                      ),
                      data: (bytes) => GestureDetector(
                        onTap: () => _openFullscreen(context, bytes),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.memory(
                            bytes,
                            height: 220,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const SizedBox(
                              height: 120,
                              child: Center(child: Text('No se pudo mostrar la imagen.')),
                            ),
                          ),
                        ),
                      ),
                    )
                : Text(
                    'El estudiante no adjuntó documento.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
          ),
          if (!item.isPending) ...[
            const SizedBox(height: 12),
            _Card(
              title: 'Resolución',
              child: Text(
                item.reviewComment ?? 'Sin observaciones.',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: item.isPending
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _decide(context, ReviewDecision.reject),
                        child: const Text('Rechazar'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _decide(context, ReviewDecision.approve),
                        child: const Text('Aprobar'),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.title});

  final String? title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
          ],
          child,
        ],
      ),
    );
  }
}

class _DecisionSheet extends ConsumerStatefulWidget {
  const _DecisionSheet({required this.item, required this.decision});

  final JustificationReview item;
  final ReviewDecision decision;

  @override
  ConsumerState<_DecisionSheet> createState() => _DecisionSheetState();
}

class _DecisionSheetState extends ConsumerState<_DecisionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _comment = TextEditingController();
  bool _saving = false;
  String? _error;

  bool get _isReject => widget.decision == ReviewDecision.reject;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final navigator = Navigator.of(context);
    setState(() {
      _saving = true;
      _error = null;
    });

    final Failure? failure =
        await ref.read(justificationReviewControllerProvider.notifier).review(
              id: widget.item.id,
              decision: widget.decision,
              comment: _comment.text,
            );

    if (!mounted) return;

    if (failure == null) {
      navigator.pop(true);
    } else {
      setState(() {
        _saving = false;
        _error = failureMessage(failure);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _isReject ? 'Rechazar justificación' : 'Aprobar justificación',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              titleCaseName(widget.item.studentName),
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _comment,
              enabled: !_saving,
              maxLines: 3,
              maxLength: ReviewJustificationUseCase.maxCommentLength,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: _isReject
                    ? 'Motivo del rechazo (obligatorio)'
                    : 'Observación (opcional)',
              ),
              validator: (value) {
                if (!_isReject) return null;
                return (value?.trim().length ?? 0) <
                        ReviewJustificationUseCase.minRejectCommentLength
                    ? 'Indica el motivo (mínimo ${ReviewJustificationUseCase.minRejectCommentLength} caracteres).'
                    : null;
              },
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              ErrorBanner(message: _error!),
            ],
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              child: _saving
                  ? SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: theme.colorScheme.onPrimary,
                      ),
                    )
                  : Text(_isReject ? 'Confirmar rechazo' : 'Confirmar aprobación'),
            ),
          ],
        ),
      ),
    );
  }
}