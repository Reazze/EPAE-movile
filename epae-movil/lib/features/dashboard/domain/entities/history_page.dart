import 'package:equatable/equatable.dart';

import 'history_item.dart';

class HistoryPage extends Equatable {
  const HistoryPage({
    required this.items,
    required this.page,
    required this.hasMore,
  });

  final List<HistoryItem> items;
  final int page;
  final bool hasMore;

  @override
  List<Object?> get props => [items, page, hasMore];
}