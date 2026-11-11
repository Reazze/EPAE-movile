import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/device_info_service.dart';
import '../providers/auth_controller.dart';

final _deviceUidProvider = FutureProvider.autoDispose<String>((ref) {
  return ref.watch(deviceInfoServiceProvider).getDeviceUid();
});

class DeviceBindingScreen extends ConsumerWidget {
  const DeviceBindingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final uid = ref.watch(_deviceUidProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(Icons.phonelink_lock_outlined, size: 84, color: scheme.primary),
              const SizedBox(height: 24),
              Text(
                'Dispositivo no autorizado',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Tu cuenta está vinculada a otro dispositivo. Contacta a la administración del CETPRO EPAE para restablecer la vinculación.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: scheme.outline),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ID de este dispositivo', style: theme.textTheme.labelMedium),
                    const SizedBox(height: 4),
                    uid.when(
                      data: SelectableText.new,
                      loading: () => const Text('...'),
                      error: (_, __) => const Text('No disponible'),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () =>
                    ref.read(authControllerProvider.notifier).logout(),
                child: const Text('Volver al inicio de sesión'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}