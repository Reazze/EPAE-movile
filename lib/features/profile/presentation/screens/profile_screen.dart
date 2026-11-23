import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/session_state.dart';
import '../../../../core/theme/theme_mode_provider.dart';
import '../../../../core/utils/device_info_service.dart';
import '../../../../core/utils/name_utils.dart';
import '../../../auth/presentation/providers/current_user_provider.dart';
import '../../../auth/presentation/widgets/logout_dialog.dart';
import '../../../dashboard/presentation/widgets/inline_error.dart';
import '../../domain/entities/module_info.dart';
import '../../domain/entities/profile_details.dart';
import '../../domain/entities/user_profile.dart';
import '../providers/profile_provider.dart';

final _deviceProvider =
    FutureProvider.autoDispose<({String uid, String model})>((ref) async {
  final service = ref.watch(deviceInfoServiceProvider);
  return (uid: await service.getDeviceUid(), model: await service.getDeviceModel());
});

final _versionProvider = FutureProvider.autoDispose<String>((ref) async {
  final info = await PackageInfo.fromPlatform();
  return 'v${info.version} (${info.buildNumber})';
});

String _formatDate(DateTime? date) =>
    date == null ? '—' : DateFormat("d 'de' MMMM 'de' yyyy", 'es').format(date);

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final profile = ref.watch(profileProvider);
    final mode = ref.watch(themeModeProvider);
    final device = ref.watch(_deviceProvider);
    final version = ref.watch(_versionProvider);

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final data = profile.valueOrNull;

    final role = data?.role ?? user?.role ?? UserRole.student;
    final name = titleCaseName(data?.fullName ?? user?.fullName ?? '');
    final initials = name
        .split(' ')
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0])
        .join()
        .toUpperCase();

    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(profileProvider);
          try {
            await ref.read(profileProvider.future);
          } catch (_) {
            // El error se muestra en la sección correspondiente.
          }
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: CircleAvatar(
                radius: 38,
                backgroundColor: scheme.primary,
                child: Text(
                  initials,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: scheme.onPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              role == UserRole.teacher ? 'Docente' : 'Estudiante',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            if (data?.details case final StudentDetails details
                when details.enrollmentStatus != null) ...[
              const SizedBox(height: 8),
              Center(child: _StatusChip(status: details.enrollmentStatus!)),
            ],
            const SizedBox(height: 24),
            _Section(
              title: 'Información personal',
              child: Column(
                children: [
                  _InfoRow(
                    icon: Icons.badge_outlined,
                    label: 'DNI',
                    value: data?.dni ?? user?.dni ?? '—',
                  ),
                  _InfoRow(
                    icon: Icons.mail_outline,
                    label: 'Correo electrónico',
                    value: data?.email ?? user?.email ?? '—',
                  ),
                  _InfoRow(
                    icon: Icons.phone_outlined,
                    label: 'Teléfono',
                    value: data?.phone ?? '—',
                  ),
                  _InfoRow(
                    icon: Icons.cake_outlined,
                    label: 'Fecha de nacimiento',
                    value: _formatDate(data?.birthDate),
                  ),
                  _InfoRow(
                    icon: Icons.location_on_outlined,
                    label: 'Dirección',
                    value: data?.address ?? '—',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            profile.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, _) => InlineError(
                error: error,
                onRetry: () => ref.invalidate(profileProvider),
              ),
              data: _roleSections,
            ),
            const SizedBox(height: 16),
            _Section(
              title: 'Apariencia',
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<ThemeMode>(
                  segments: const [
                    ButtonSegment(
                      value: ThemeMode.light,
                      icon: Icon(Icons.light_mode_outlined),
                      label: Text('Light'),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      icon: Icon(Icons.dark_mode_outlined),
                      label: Text('Dark'),
                    ),
                    ButtonSegment(
                      value: ThemeMode.system,
                      icon: Icon(Icons.brightness_auto_outlined),
                      label: Text('Auto'),
                    ),
                  ],
                  selected: {mode},
                  onSelectionChanged: (selection) =>
                      ref.read(themeModeProvider.notifier).set(selection.first),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _Section(
              title: 'Este dispositivo',
              child: device.when(
                data: (info) => Column(
                  children: [
                    _InfoRow(
                      icon: Icons.smartphone_outlined,
                      label: 'Modelo',
                      value: info.model,
                    ),
                    _InfoRow(
                      icon: Icons.fingerprint,
                      label: 'ID de dispositivo',
                      value: info.uid,
                      selectable: true,
                    ),
                  ],
                ),
                loading: () => const Padding(
                  padding: EdgeInsets.all(8),
                  child: LinearProgressIndicator(),
                ),
                error: (_, __) => const Text('No disponible'),
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () => confirmAndLogout(context, ref),
              icon: const Icon(Icons.logout),
              label: const Text('Cerrar sesión'),
            ),
            const SizedBox(height: 16),
            Text(
              version.valueOrNull ?? '',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleSections(UserProfile profile) {
    return switch (profile.details) {
      final StudentDetails d => Column(
          children: [
            _Section(
              title: 'Datos académicos',
              child: Column(
                children: [
                  _InfoRow(
                    icon: Icons.numbers,
                    label: 'Código de estudiante',
                    value: d.studentCode ?? '—',
                  ),
                  _InfoRow(
                    icon: Icons.school_outlined,
                    label: 'Programa de estudios',
                    value: d.program ?? '—',
                  ),
                  _InfoRow(
                    icon: Icons.layers_outlined,
                    label: 'Ciclo',
                    value: d.cycle ?? '—',
                  ),
                  _InfoRow(
                    icon: Icons.event_available_outlined,
                    label: 'Matriculado desde',
                    value: _formatDate(d.enrolledSince),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _ModulesSection(title: 'Mis módulos', modules: d.modules),
          ],
        ),
      final TeacherDetails d => Column(
          children: [
            _Section(
              title: 'Datos profesionales',
              child: Column(
                children: [
                  _InfoRow(
                    icon: Icons.numbers,
                    label: 'Código de docente',
                    value: d.employeeCode ?? '—',
                  ),
                  _InfoRow(
                    icon: Icons.workspace_premium_outlined,
                    label: 'Especialidad',
                    value: d.specialty ?? '—',
                  ),
                  _InfoRow(
                    icon: Icons.work_outline,
                    label: 'Cargo o condición',
                    value: d.position ?? '—',
                  ),
                  _InfoRow(
                    icon: Icons.event_available_outlined,
                    label: 'En la institución desde',
                    value: _formatDate(d.hiredSince),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _ModulesSection(title: 'Módulos que dicta', modules: d.modules),
          ],
        ),
    };
  }
}

class _ModulesSection extends StatelessWidget {
  const _ModulesSection({required this.title, required this.modules});

  final String title;
  final List<ModuleInfo> modules;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;

    return _Section(
      title: '$title (${modules.length})',
      child: modules.isEmpty
          ? Text('Sin módulos asignados.', style: TextStyle(color: muted))
          : Column(
              children: [
                for (final module in modules)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.menu_book_outlined, size: 20, color: theme.colorScheme.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                module.name,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              for (final line in [
                                if (module.teacherName != null)
                                  'Docente: ${titleCaseName(module.teacherName!)}',
                                if (module.classroom != null) module.classroom!,
                                if (module.schedule != null) module.schedule!,
                                if (module.studentCount != null)
                                  '${module.studentCount} estudiantes',
                              ])
                                Text(
                                  line,
                                  style: theme.textTheme.bodySmall?.copyWith(color: muted),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final EnrollmentStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      EnrollmentStatus.active => ('Matrícula activa', AppColors.onTime),
      EnrollmentStatus.suspended => ('Matrícula suspendida', AppColors.late),
      EnrollmentStatus.graduated => ('Egresado', AppColors.offline),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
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
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.selectable = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: muted),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.bodySmall?.copyWith(color: muted)),
                selectable
                    ? SelectableText(value, style: theme.textTheme.bodyMedium)
                    : Text(value, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}