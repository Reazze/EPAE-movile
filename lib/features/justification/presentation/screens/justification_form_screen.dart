import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/errors/error_banner.dart';
import '../../../attendance/presentation/widgets/attendance_status_ui.dart';
import '../../../dashboard/domain/entities/history_item.dart';
import '../../domain/entities/justification.dart';
import '../../domain/usecases/create_justification_usecase.dart';
import '../providers/justification_controller.dart';

class JustificationFormScreen extends ConsumerStatefulWidget {
  const JustificationFormScreen({required this.item, super.key});

  final HistoryItem item;

  @override
  ConsumerState<JustificationFormScreen> createState() =>
      _JustificationFormScreenState();
}

class _JustificationFormScreenState
    extends ConsumerState<JustificationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _reason = TextEditingController();
  final _picker = ImagePicker();
  String? _attachmentPath;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        imageQuality: 80,
      );
      if (file != null && mounted) setState(() => _attachmentPath = file.path);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudo acceder a la cámara o galería. Revisa los permisos.',
          ),
        ),
      );
    }
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await ref.read(justificationControllerProvider.notifier).submit(
          attendanceId: widget.item.id,
          reason: _reason.text,
          attachmentPath: _attachmentPath,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(justificationControllerProvider);
    final isLoading = state.isLoading;
    final error = state.error;

    ref.listen<AsyncValue<Justification?>>(justificationControllerProvider,
        (_, next) {
      if (next.valueOrNull == null) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Justificación enviada. Quedará en revisión.'),
        ),
      );
      if (context.canPop()) context.pop();
    });

    final item = widget.item;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          item.status.label == 'Tardanza'
              ? 'Justificar tardanza'
              : 'Justificar falta',
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: scheme.outline),
                  ),
                  child: Row(
                    children: [
                      Icon(item.status.icon, color: item.status.color),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.moduleName,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${DateFormat("EEEE d 'de' MMMM", 'es').format(item.sessionDate)} · ${item.status.label}',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                if (error is Failure) ...[
                  ErrorBanner(message: failureMessage(error)),
                  const SizedBox(height: 16),
                ],
                TextFormField(
                  controller: _reason,
                  enabled: !isLoading,
                  maxLines: 5,
                  maxLength: CreateJustificationUseCase.maxReasonLength,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'Describe el motivo de tu inasistencia',
                    alignLabelWithHint: true,
                  ),
                  validator: (value) => (value?.trim().length ?? 0) <
                          CreateJustificationUseCase.minReasonLength
                      ? 'Escribe al menos ${CreateJustificationUseCase.minReasonLength} caracteres.'
                      : null,
                ),
                const SizedBox(height: 12),
                Text(
                  'Certificado o documento (opcional)',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                if (_attachmentPath == null)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed:
                              isLoading ? null : () => _pick(ImageSource.camera),
                          icon: const Icon(Icons.photo_camera_outlined),
                          label: const Text('Cámara'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: isLoading
                              ? null
                              : () => _pick(ImageSource.gallery),
                          icon: const Icon(Icons.photo_library_outlined),
                          label: const Text('Galería'),
                        ),
                      ),
                    ],
                  )
                else
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.file(
                          File(_attachmentPath!),
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: IconButton.filled(
                          tooltip: 'Quitar imagen',
                          onPressed: isLoading
                              ? null
                              : () => setState(() => _attachmentPath = null),
                          icon: const Icon(Icons.close),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 28),
                ElevatedButton(
                  onPressed: isLoading ? null : _submit,
                  child: isLoading
                      ? SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: scheme.onPrimary,
                          ),
                        )
                      : const Text('Enviar justificación'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}