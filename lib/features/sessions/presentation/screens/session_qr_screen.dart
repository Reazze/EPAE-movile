import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/errors/error_banner.dart';
import '../providers/qr_display_controller.dart';

class SessionQrScreen extends ConsumerStatefulWidget {
  const SessionQrScreen({required this.sessionId, this.title, super.key});

  final String sessionId;
  final String? title;

  @override
  ConsumerState<SessionQrScreen> createState() => _SessionQrScreenState();
}

class _SessionQrScreenState extends ConsumerState<SessionQrScreen> {
  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(qrDisplayControllerProvider(widget.sessionId));
    final token = state.token;
    final seconds = (state.remaining.inMilliseconds / 1000).ceil();

    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(widget.title ?? 'Código de asistencia'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final size = constraints.maxWidth;

                        if (token != null) {
                          return QrImageView(
                            data: token.value,
                            size: size,
                            backgroundColor: Colors.white,
                            errorCorrectionLevel: QrErrorCorrectLevel.M,
                            semanticsLabel: 'Código QR de asistencia',
                          );
                        }

                        return SizedBox(
                          height: size,
                          child: Center(
                            child: state.failure != null
                                ? ErrorBanner(
                                    message: failureMessage(state.failure!),
                                  )
                                : const CircularProgressIndicator(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (token != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: state.progress,
                        minHeight: 10,
                        backgroundColor: Colors.white24,
                        color: state.progress < 0.25
                            ? AppColors.late
                            : Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Se actualiza en ${seconds}s',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    if (token.manualCode != null) ...[
                      const SizedBox(height: 24),
                      const Text(
                        'Código manual',
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      SelectableText(
                        token.manualCode!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 6,
                        ),
                      ),
                    ],
                    if (state.failure != null) ...[
                      const SizedBox(height: 16),
                      const Text(
                        'Reintentando actualizar el código…',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
