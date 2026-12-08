import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MonthSelector extends StatelessWidget {
  const MonthSelector({
    required this.value,
    required this.onChanged,
    this.allowAll = true,
    super.key,
  });

  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final bool allowAll;

  static const int _all = -1;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final format = DateFormat('MMMM yyyy', 'es');
    final label = value == null ? 'Todo el semestre' : format.format(value!);

    return PopupMenuButton<int>(
      onSelected: (offset) => onChanged(
        offset == _all ? null : DateTime(now.year, now.month - offset),
      ),
      itemBuilder: (_) => [
        if (allowAll)
          const PopupMenuItem(value: _all, child: Text('Todo el semestre')),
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
    );
  }
}