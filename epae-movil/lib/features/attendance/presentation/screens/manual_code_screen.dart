import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/router/session_state.dart';
import '../../../../core/utils/location_service.dart';
import '../../domain/entities/mark_source.dart';
import '../../domain/entities/qr_payload.dart';
import '../providers/mark_attendance_controller.dart';
import '../widgets/mark_outcome_panel.dart';

class ManualCodeScreen extends ConsumerStatefulWidget {
  const ManualCodeScreen({super.key});

  @override
  ConsumerState<ManualCodeScreen> createState() => _ManualCodeScreenState();
}

class _ManualCodeScreenState extends ConsumerState<ManualCodeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await ref.read(markAttendanceControllerProvider.notifier).mark(
          rawPayload: _controller.text,
          source: MarkSource.manual,
        );
  }

  void _retry() => ref.read(markAttendanceControllerProvider.notifier).reset();

  void _finish() {
    ref.read(markAttendanceControllerProvider.notifier).reset();
    context.go(AppRoutes.homeFor(ref.read(sessionProvider).role));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(markAttendanceControllerProvider);
    final showPanel =
        state.isLoading || state.hasError || state.valueOrNull != null;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Código manual')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: showPanel
                  ? MarkOutcomePanel(
                      state: state,
                      onDone: _finish,
                      onRetry: _retry,
                      onOpenSettings: () =>
                          ref.read(locationServiceProvider).openAppSettings(),
                    )
                  : Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Ingresa el código que muestra el docente en pantalla.',
                            style: theme.textTheme.bodyLarge,
                          ),
                          const SizedBox(height: 20),
                          TextFormField(
                            controller: _controller,
                            autofocus: true,
                            textCapitalization: TextCapitalization.characters,
                            textInputAction: TextInputAction.done,
                            enableSuggestions: false,
                            autocorrect: false,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp('[A-Za-z0-9-]'),
                              ),
                              LengthLimitingTextInputFormatter(64),
                            ],
                            onFieldSubmitted: (_) => _submit(),
                            decoration: const InputDecoration(
                              hintText: 'Código de asistencia',
                              prefixIcon: Icon(Icons.pin_outlined),
                            ),
                            validator: (value) =>
                                QrPayload.tryParse(value) == null
                                    ? 'Ingresa un código válido.'
                                    : null,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: _submit,
                            child: const Text('Registrar asistencia'),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}