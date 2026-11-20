import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_routes.dart';
import '../../../attendance/domain/entities/attendance_status.dart';
import '../../../attendance/presentation/widgets/attendance_status_ui.dart';
import '../../../justification/domain/entities/justification_status.dart';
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
    final month = ref.read(historyFiltersProvider).month;
    ref.invalidate(attendanceSummaryProvider(month));
    await ref.read(historyControllerProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final filters = ref.watch(historyFiltersProvider);
    final summary = ref.watch(attendanceSummaryProvider(filters.month));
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
                    _Filters(filters: filters),
                    const SizedBox(height: 16),
                    summary.when(
                      data: (data) => AttendanceSummaryCard(summary: data),
                      loading: () => const SizedBox(
                        height: 120,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (error, _) => InlineError(
                        error: error,
                        onRetry: () => ref
                            .invalidate(attendanceSummaryProvider(filters.month)),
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
                  return const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(child: Text('Sin registros para este filtro.')),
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

class _Filters extends ConsumerWidget {
  const _Filters({required this.filters});

  final HistoryFilters filters;

  static const int _allMonths = -1;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(historyFiltersProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final format = DateFormat('MMMM yyyy', 'es');

    final label = filters.month == null
        ? 'Todo el semestre'
        : format.format(filters.month!);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PopupMenuButton<int>(
          onSelected: (offset) => notifier.setMonth(
            offset == _allMonths
                ? null
                : DateTime(now.year, now.month - offset),
          ),
          itemBuilder: (_) => [
            const PopupMenuItem(value: _allMonths, child: Text('Todo el semestre')),
            for (var i = 0; i < 6; i++)
              PopupMenuItem(
                value: i,
                child: Text(format.format(DateTime(now.year, now.month - i))),
              ),
          ],
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: scheme.outline),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.calendar_month_outlined, size: 18),
                const SizedBox(width: 8),
                Text(label),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: const Text('Todos'),
                selected: filters.status == null,
                onSelected: (_) => notifier.setStatus(null),
              ),
              for (final status in AttendanceStatus.values) ...[
                const SizedBox(width: 8),
                ChoiceChip(
                  label: Text(status.label),
                  selected: filters.status == status,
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