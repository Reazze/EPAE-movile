import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_routes.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../../attendance/presentation/widgets/attendance_status_ui.dart';
import '../../../justification/domain/entities/justification_status.dart';
import '../../domain/entities/attendance_filter.dart';
import '../../domain/entities/history_item.dart';
import '../providers/attendance_summary_provider.dart';
import '../providers/history_controller.dart';
import '../providers/history_filters.dart';
import '../widgets/attendance_summary_card.dart';
import '../widgets/inline_error.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scroll.hasClients && _scroll.position.extentAfter < 400) {
      ref.read(historyControllerProvider.notifier).loadMore();
    }
  }

  Future<void> _refresh() async {
    final filter = ref.read(historyFiltersProvider);
    ref
      ..invalidate(attendanceSummaryProvider(filter.withoutStatus()))
      ..invalidate(attendanceSummaryProvider(const AttendanceFilter()));
    await ref.read(historyControllerProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(historyFiltersProvider);
    final notifier = ref.read(historyFiltersProvider.notifier);
    final summaryKey = filter.withoutStatus();
    final summary = ref.watch(attendanceSummaryProvider(summaryKey));
    final history = ref.watch(historyControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Historial')),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: CustomScrollView(
          controller: _scroll,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _FiltersPanel(filter: filter),
                    const SizedBox(height: 16),
                    summary.when(
                      data: (data) => AttendanceSummaryCard(
                        summary: data,
                        selectedStatus: filter.status,
                        selectedModuleId: filter.moduleId,
                        onStatusTap: (status) => notifier
                            .setStatus(filter.status == status ? null : status),
                        onModuleTap: (module) => notifier.setModule(
                          filter.moduleId == module.id ? null : module.id,
                        ),
                      ),
                      loading: () => const SizedBox(
                        height: 120,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (error, _) => InlineError(
                        error: error,
                        onRetry: () =>
                            ref.invalidate(attendanceSummaryProvider(summaryKey)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            history.when(
              loading: () => const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
              error: (error, _) => SliverToBoxAdapter(
                child: InlineError(
                  error: error,
                  onRetry: () => ref.invalidate(historyControllerProvider),
                ),
              ),
              data: (state) {
                if (state.items.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(40),
                      child: Center(
                        child: Text(
                          filter.isEmpty
                              ? 'Aún no tienes registros.'
                              : 'Sin registros para estos filtros.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  );
                }
                return SliverMainAxisGroup(
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverList.separated(
                        itemCount: state.items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) =>
                            _HistoryTile(item: state.items[index]),
                      ),
                    ),
                    if (state.isLoadingMore)
                      const SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      ),
                    const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FiltersPanel extends ConsumerWidget {
  const _FiltersPanel({required this.filter});

  final AttendanceFilter filter;

  static const int _allPeriod = -2;
  static const int _customPeriod = -3;
  static const String _allModules = '__all__';

  static String _periodLabel(AttendanceFilter f) {
    if (!f.hasRange) return 'Todo el semestre';

    final from = f.from!;
    final to = f.to!;
    final lastOfMonth = DateTime(from.year, from.month + 1, 0);
    if (from.day == 1 && to == lastOfMonth) {
      return DateFormat('MMMM yyyy', 'es').format(from);
    }
    final format = DateFormat('d MMM', 'es');
    return '${format.format(from)} – ${format.format(to)}';
  }

  Future<void> _pickRange(WidgetRef ref, BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: now,
      initialDateRange: filter.hasRange
          ? DateTimeRange(start: filter.from!, end: filter.to!)
          : null,
      saveText: 'Aplicar',
    );
    if (picked != null) {
      ref.read(historyFiltersProvider.notifier).setRange(picked.start, picked.end);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(historyFiltersProvider.notifier);
    final modules =
        ref.watch(attendanceSummaryProvider(const AttendanceFilter())).valueOrNull?.modules ??
            const [];
    final now = DateTime.now();
    final monthFormat = DateFormat('MMMM yyyy', 'es');

    final selectedModule = modules
        .where((m) => m.id == filter.moduleId)
        .map((m) => m.name)
        .firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            PopupMenuButton<int>(
              onSelected: (value) {
                if (value == _allPeriod) {
                  notifier.clearPeriod();
                } else if (value == _customPeriod) {
                  _pickRange(ref, context);
                } else {
                  notifier.setMonth(DateTime(now.year, now.month - value));
                }
              },
              itemBuilder: (_) => [
                const PopupMenuItem(
                  value: _allPeriod,
                  child: Text('Todo el semestre'),
                ),
                for (var i = 0; i < 6; i++)
                  PopupMenuItem(
                    value: i,
                    child: Text(monthFormat.format(DateTime(now.year, now.month - i))),
                  ),
                const PopupMenuItem(
                  value: _customPeriod,
                  child: Text('Rango de fechas…'),
                ),
              ],
              child: _MenuChip(
                icon: Icons.calendar_month_outlined,
                label: _periodLabel(filter),
                active: filter.hasRange,
              ),
            ),
            PopupMenuButton<String>(
              enabled: modules.isNotEmpty,
              onSelected: (id) => notifier.setModule(id == _allModules ? null : id),
              itemBuilder: (_) => [
                const PopupMenuItem(
                  value: _allModules,
                  child: Text('Todos los módulos'),
                ),
                for (final module in modules)
                  PopupMenuItem(value: module.id, child: Text(module.name)),
              ],
              child: _MenuChip(
                icon: Icons.menu_book_outlined,
                label: selectedModule ?? 'Todos los módulos',
                active: filter.moduleId != null,
              ),
            ),
            if (!filter.isEmpty)
              ActionChip(
                avatar: const Icon(Icons.filter_alt_off_outlined, size: 18),
                label: const Text('Limpiar'),
                onPressed: notifier.clearAll,
              ),
          ],
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: const Text('Todos'),
                selected: filter.status == null,
                onSelected: (_) => notifier.setStatus(null),
              ),
              for (final status in AttendanceStatus.values) ...[
                const SizedBox(width: 8),
                ChoiceChip(
                  label: Text(status.label),
                  selected: filter.status == status,
                  onSelected: (_) => notifier.setStatus(status),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuChip extends StatelessWidget {
  const _MenuChip({
    required this.icon,
    required this.label,
    required this.active,
  });

  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: active ? scheme.primary.withValues(alpha: 0.10) : scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: active ? scheme.primary : scheme.outline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 180),
            child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.item});

  final HistoryItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final status = item.status;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outline),
      ),
      child: Row(
        children: [
          Icon(status.icon, color: status.color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.moduleName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${DateFormat('EEE d MMM', 'es').format(item.sessionDate)} · ${status.label}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (item.justification != null)
            _JustificationChip(status: item.justification!)
          else if (item.canJustify)
            TextButton(
              onPressed: () =>
                  context.push(AppRoutes.newJustification, extra: item),
              child: const Text('Justificar'),
            ),
        ],
      ),
    );
  }
}

class _JustificationChip extends StatelessWidget {
  const _JustificationChip({required this.status});

  final JustificationStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      JustificationStatus.pending => ('En revisión', AppColors.offline),
      JustificationStatus.approved => ('Justificada', AppColors.onTime),
      JustificationStatus.rejected => ('Rechazada', AppColors.error),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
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