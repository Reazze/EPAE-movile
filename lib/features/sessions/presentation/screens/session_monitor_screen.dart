import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/utils/name_utils.dart';
import '../../../../core/errors/error_banner.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../../attendance/presentation/widgets/attendance_status_ui.dart';
import '../../../dashboard/presentation/widgets/inline_error.dart';
import '../../domain/entities/attendance_origin.dart';
import '../../domain/entities/session_attendance.dart';
import '../../domain/entities/session_attendee.dart';
import '../../domain/entities/session_status.dart';
import '../../domain/usecases/adjust_attendance_usecase.dart';
import '../providers/session_monitor_controller.dart';

enum _Filter { all, marked, pending }

class SessionMonitorScreen extends ConsumerStatefulWidget {
  const SessionMonitorScreen({required this.sessionId, this.title, super.key});

  final String sessionId;
  final String? title;

  @override
  ConsumerState<SessionMonitorScreen> createState() =>
      _SessionMonitorScreenState();
}

class _SessionMonitorScreenState extends ConsumerState<SessionMonitorScreen> {
  _Filter _filter = _Filter.all;

  void _openAdjust(SessionAttendee attendee) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _AdjustSheet(
        sessionId: widget.sessionId,
        attendee: attendee,
      ),
    );
  }

  bool _matches(SessionAttendee a) => switch (_filter) {
        _Filter.all => true,
        _Filter.marked => a.hasMarked,
        _Filter.pending => !a.hasMarked,
      };

  @override
  Widget build(BuildContext context) {
    final provider = sessionMonitorControllerProvider(widget.sessionId);
    final monitor = ref.watch(provider);
    final isOpen = monitor.valueOrNull?.session.status == SessionStatus.open;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? 'Asistencia de la sesión'),
        actions: [
          if (isOpen)
            IconButton(
              tooltip: 'Mostrar QR',
              onPressed: () =>
                  context.push(AppRoutes.sessionQr(widget.sessionId)),
              icon: const Icon(Icons.qr_code_2),
            ),
        ],
      ),
      body: monitor.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: InlineError(
              error: error, onRetry: () => ref.invalidate(provider),),
        ),
        data: (data) {
          final attendees = [...data.attendees]
            ..sort((a, b) => a.fullName.compareTo(b.fullName));
          final visible = attendees.where(_matches).toList();

          return Column(
            children: [
              _Summary(data: data),
              _FilterBar(
                selected: _filter,
                onChanged: (value) => setState(() => _filter = value),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(provider);
                    try {
                      await ref.read(provider.future);
                    } catch (_) {
                      // El error se muestra en pantalla.
                    }
                  },
                  child: visible.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: const [
                            SizedBox(height: 80),
                            Center(
                                child: Text('Sin estudiantes en este filtro.'),),
                          ],
                        )
                      : ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          itemCount: visible.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (context, index) => _AttendeeTile(
                            attendee: visible[index],
                            onAdjust: () => _openAdjust(visible[index]),
                          ),
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.data});

  final SessionAttendance data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = data.total == 0 ? 0.0 : data.markedCount / data.total;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _StatTile(
                  label: 'Puntual',
                  count: data.onTimeCount,
                  color: AppColors.onTime,),
              const SizedBox(width: 8),
              _StatTile(
                  label: 'Tardanza',
                  count: data.lateCount,
                  color: AppColors.late,),
              const SizedBox(width: 8),
              _StatTile(
                  label: 'Falta',
                  count: data.absentCount,
                  color: AppColors.absent,),
              const SizedBox(width: 8),
              _StatTile(
                  label: 'Sin marcar',
                  count: data.notMarkedCount,
                  color: AppColors.offline,),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(value: progress, minHeight: 8),
          ),
          const SizedBox(height: 6),
          Text(
            '${data.markedCount} de ${data.total} han marcado'
            '${data.session.status == SessionStatus.open ? ' · en vivo' : ''}',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.selected, required this.onChanged});

  final _Filter selected;
  final ValueChanged<_Filter> onChanged;

  @override
  Widget build(BuildContext context) {
    const labels = {
      _Filter.all: 'Todos',
      _Filter.marked: 'Marcaron',
      _Filter.pending: 'Sin marcar',
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (final filter in _Filter.values) ...[
            ChoiceChip(
              label: Text(labels[filter]!),
              selected: selected == filter,
              onSelected: (_) => onChanged(filter),
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

class _AttendeeTile extends StatelessWidget {
  const _AttendeeTile({required this.attendee, required this.onAdjust});

  final SessionAttendee attendee;
  final VoidCallback onAdjust;

  String? get _originLabel => switch (attendee.origin) {
        AttendanceOrigin.qr => 'QR',
        AttendanceOrigin.manual => 'Código manual',
        AttendanceOrigin.teacher => 'Corregida por docente',
        null => null,
      };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final status = attendee.status;

    final subtitle = [
      status?.label ?? 'Sin marcar',
      attendee.dni,
      if (attendee.markedAt != null)
        DateFormat.Hm('es').format(attendee.markedAt!),
      if (_originLabel != null) _originLabel!,
    ].join(' · ');

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outline),
      ),
      child: ListTile(
        leading: Icon(
          status?.icon ?? Icons.hourglass_empty_rounded,
          color: status?.color ?? AppColors.offline,
        ),
        title: Text(titleCaseName(attendee.fullName)),
        subtitle: Text(subtitle),
        trailing: IconButton(
          tooltip: 'Corregir asistencia',
          onPressed: onAdjust,
          icon: const Icon(Icons.edit_outlined),
        ),
      ),
    );
  }
}

class _AdjustSheet extends ConsumerStatefulWidget {
  const _AdjustSheet({required this.sessionId, required this.attendee});

  final String sessionId;
  final SessionAttendee attendee;

  @override
  ConsumerState<_AdjustSheet> createState() => _AdjustSheetState();
}

class _AdjustSheetState extends ConsumerState<_AdjustSheet> {
  final _formKey = GlobalKey<FormState>();
  final _reason = TextEditingController();
  late AttendanceStatus _status;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _status = widget.attendee.status ?? AttendanceStatus.onTime;
  }

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() {
      _saving = true;
      _error = null;
    });

    final Failure? failure = await ref
        .read(sessionMonitorControllerProvider(widget.sessionId).notifier)
        .adjust(
          studentId: widget.attendee.studentId,
          status: _status,
          reason: _reason.text,
        );

    if (!mounted) return;

    if (failure == null) {
      navigator.pop();
      messenger.showSnackBar(
        const SnackBar(content: Text('Asistencia corregida.')),
      );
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
              titleCaseName(widget.attendee.fullName),
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text('Corregir asistencia', style: theme.textTheme.bodySmall),
            const SizedBox(height: 16),
            SegmentedButton<AttendanceStatus>(
              segments: [
                for (final status in AttendanceStatus.values)
                  ButtonSegment(value: status, label: Text(status.label)),
              ],
              selected: {_status},
              onSelectionChanged: _saving
                  ? null
                  : (selection) => setState(() => _status = selection.first),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _reason,
              enabled: !_saving,
              maxLines: 3,
              maxLength: AdjustAttendanceUseCase.maxReasonLength,
              textCapitalization: TextCapitalization.sentences,
              decoration:
                  const InputDecoration(hintText: 'Motivo de la corrección'),
              validator: (value) => (value?.trim().length ?? 0) <
                      AdjustAttendanceUseCase.minReasonLength
                  ? 'Indica el motivo (mínimo ${AdjustAttendanceUseCase.minReasonLength} caracteres).'
                  : null,
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              ErrorBanner(message: _error!),
            ],
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _saving ? null : _save,
              child: _saving
                  ? SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: theme.colorScheme.onPrimary,
                      ),
                    )
                  : const Text('Guardar corrección'),
            ),
          ],
        ),
      ),
    );
  }
}
