import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/router/session_failure_handler.dart';
import '../../dashboard_providers.dart';
import '../../domain/entities/history_item.dart';
import 'history_filters.dart';

class HistoryState extends Equatable {
  const HistoryState({
    required this.items,
    required this.page,
    required this.hasMore,
    this.isLoadingMore = false,
    this.loadMoreFailure,
  });

  final List<HistoryItem> items;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final Failure? loadMoreFailure;

  HistoryState copyWith({bool? isLoadingMore, Failure? loadMoreFailure}) {
    return HistoryState(
      items: items,
      page: page,
      hasMore: hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadMoreFailure: loadMoreFailure,
    );
  }

  @override
  List<Object?> get props =>
      [items, page, hasMore, isLoadingMore, loadMoreFailure];
}

class HistoryController extends AutoDisposeAsyncNotifier<HistoryState> {
  @override
  Future<HistoryState> build() async {
    final filters = ref.watch(historyFiltersProvider);

    final result = await ref.read(getAttendanceHistoryUseCaseProvider)(
      month: filters.month,
      status: filters.status,
    );

    return result.fold(
      (failure) {
        ref.handleSessionFailure(failure);
        throw failure;
      },
      (page) => HistoryState(
        items: page.items,
        page: page.page,
        hasMore: page.hasMore,
      ),
    );
  }

  Future<void> loadMore() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore || current.isLoadingMore) return;

    final keepAlive = ref.keepAlive();
    state = AsyncData(current.copyWith(isLoadingMore: true));

    try {
      final filters = ref.read(historyFiltersProvider);
      final result = await ref.read(getAttendanceHistoryUseCaseProvider)(
        page: current.page + 1,
        month: filters.month,
        status: filters.status,
      );

      state = AsyncData(
        result.fold(
          (failure) {
            ref.handleSessionFailure(failure);
            return current.copyWith(
              isLoadingMore: false,
              loadMoreFailure: failure,
            );
          },
          (page) => HistoryState(
            items: [...current.items, ...page.items],
            page: page.page,
            hasMore: page.hasMore,
          ),
        ),
      );
    } finally {
      keepAlive.close();
    }
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } catch (_) {
      // El error se muestra desde el estado del provider.
    }
  }
}

final historyControllerProvider =
    AsyncNotifierProvider.autoDispose<HistoryController, HistoryState>(
  HistoryController.new,
);