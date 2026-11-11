import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/constants/app_config.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/router/session_state.dart';
import '../../../../core/utils/location_service.dart';
import '../../domain/entities/mark_result.dart';
import '../../domain/entities/mark_source.dart';
import '../providers/mark_attendance_controller.dart';
import '../widgets/mark_outcome_panel.dart';

class QrScannerScreen extends ConsumerStatefulWidget {
  const QrScannerScreen({super.key});

  @override
  ConsumerState<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends ConsumerState<QrScannerScreen> {
  final MobileScannerController _scanner = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    formats: const [BarcodeFormat.qrCode],
  );

  bool _torchOn = false;
  bool _handling = false;
  DateTime? _lastAttempt;

  @override
  void dispose() {
    _scanner.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handling) return;

    final now = DateTime.now();
    final last = _lastAttempt;
    if (last != null && now.difference(last) < AppConfig.qrScanCooldown) return;

    final raw = capture.barcodes
        .map((b) => b.rawValue)
        .whereType<String>()
        .firstOrNull;
    if (raw == null) return;

    _handling = true;
    _lastAttempt = now;
    await _safeScannerCall(_scanner.stop);

    await ref.read(markAttendanceControllerProvider.notifier).mark(
          rawPayload: raw,
          source: MarkSource.qr,
        );
  }

  Future<void> _safeScannerCall(Future<void> Function() action) async {
    try {
      await action();
    } catch (_) {
      // La cámara puede no estar disponible; no debe romper el flujo.
    }
  }

  Future<void> _retry() async {
    ref.read(markAttendanceControllerProvider.notifier).reset();
    _handling = false;
    await _safeScannerCall(_scanner.start);
  }

  void _finish() {
    ref.read(markAttendanceControllerProvider.notifier).reset();
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.homeFor(ref.read(sessionProvider).role));
    }
  }

  Future<void> _toggleTorch() async {
    await _safeScannerCall(_scanner.toggleTorch);
    if (mounted) setState(() => _torchOn = !_torchOn);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(markAttendanceControllerProvider);

    ref.listen<AsyncValue<MarkResult?>>(markAttendanceControllerProvider,
        (_, next) {
      if (!next.isLoading && (next.hasError || next.valueOrNull != null)) {
        HapticFeedback.mediumImpact();
      }
    });

    final showPanel =
        state.isLoading || state.hasError || state.valueOrNull != null;

    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Escanear QR'),
        actions: [
          IconButton(
            tooltip: 'Linterna',
            onPressed: _toggleTorch,
            icon: Icon(_torchOn ? Icons.flash_on : Icons.flash_off),
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _scanner,
            onDetect: _onDetect,
            errorBuilder: (context, error, child) => _CameraError(
              denied: error.errorCode == MobileScannerErrorCode.permissionDenied,
              onOpenSettings: () =>
                  ref.read(locationServiceProvider).openAppSettings(),
            ),
          ),
          if (!showPanel) ...[
            IgnorePointer(
              child: Center(
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
            ),
            const IgnorePointer(
              child: Align(
                alignment: Alignment(0, 0.55),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    'Apunta al código QR proyectado por el docente',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: 32,
              child: SafeArea(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white70),
                  ),
                  onPressed: () => context.push(AppRoutes.manualCode),
                  icon: const Icon(Icons.keyboard_alt_outlined),
                  label: const Text('Ingresar código manualmente'),
                ),
              ),
            ),
          ],
          if (showPanel)
            ColoredBox(
              color: Colors.black54,
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: MarkOutcomePanel(
                      state: state,
                      onDone: _finish,
                      onRetry: _retry,
                      onOpenSettings: () =>
                          ref.read(locationServiceProvider).openAppSettings(),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CameraError extends StatelessWidget {
  const _CameraError({required this.denied, required this.onOpenSettings});

  final bool denied;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.no_photography_outlined,
                size: 64, color: Colors.white70,),
            const SizedBox(height: 16),
            Text(
              denied
                  ? 'Permiso de cámara denegado. Habilítalo en Ajustes para escanear.'
                  : 'No se pudo iniciar la cámara.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white),
            ),
            if (denied) ...[
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: onOpenSettings,
                child: const Text('Abrir ajustes'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}