import 'package:flutter/material.dart';

/// Menampilkan bottom sheet filter kategori.
/// Mengembalikan kategori terpilih, atau null jika ditutup.
Future<String?> showFilterBottomSheet(
  BuildContext context, {
  required List<String> categories,
  required String selected,
}) {
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filter Kategori',
                style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text('Pilih topik seminar yang ingin ditampilkan.',
                style: Theme.of(ctx).textTheme.bodyMedium),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in categories)
                  ChoiceChip(
                    label: Text(c),
                    selected: c == selected,
                    onSelected: (_) => Navigator.of(ctx).pop(c),
                  ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}