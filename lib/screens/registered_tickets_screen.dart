import 'package:flutter/material.dart';

import '../models/event_item.dart';
import '../models/registration_ticket.dart';

/// Daftar tiket aktif. Geser ke kiri untuk membatalkan (Dismissible).
class RegisteredTicketsScreen extends StatelessWidget {
  final List<RegistrationTicket> tickets;
  final void Function(RegistrationTicket ticket) onCancel;

  const RegisteredTicketsScreen({
    super.key,
    required this.tickets,
    required this.onCancel,
  });

  Future<bool> _confirmCancel(
      BuildContext context, RegistrationTicket ticket) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.warning_amber_rounded),
        title: const Text('Batalkan tiket?'),
        content: Text(
          'Tiket ${ticket.code} untuk "${ticket.event.title}" '
          'akan dibatalkan dan tidak dapat dikembalikan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Tidak'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Ya, batalkan'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    if (tickets.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.confirmation_number_outlined,
                  size: 64, color: Theme.of(context).colorScheme.outline),
              const SizedBox(height: 12),
              Text('Belum ada tiket aktif',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              const Text(
                'Pilih seminar pada tab pertama untuk mendaftar.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: tickets.length + 1,
          itemBuilder: (context, i) {
            if (i == 0) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                child: Text(
                  'Geser tiket ke kiri atau tekan ikon hapus untuk membatalkan.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              );
            }
            final t = tickets[i - 1];
            return Dismissible(
              key: ValueKey(t.id),
              direction: DismissDirection.endToStart,
              confirmDismiss: (_) => _confirmCancel(context, t),
              onDismissed: (_) => onCancel(t),
              background: Container(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                padding: const EdgeInsets.only(right: 20),
                alignment: Alignment.centerRight,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.error,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.delete,
                    color: Theme.of(context).colorScheme.onError),
              ),
              child: _TicketCard(
                ticket: t,
                onDelete: () async {
                  if (await _confirmCancel(context, t)) onCancel(t);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TicketCard extends StatelessWidget {
  final RegistrationTicket ticket;
  final VoidCallback onDelete;

  const _TicketCard({required this.ticket, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: ticket.event.color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(ticket.code,
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Batalkan tiket',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: onDelete,
                ),
              ],
            ),
            Text(ticket.event.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text('${ticket.name} · ${ticket.nim}',
                maxLines: 1, overflow: TextOverflow.ellipsis),
            Text('${ticket.participantType} · kit ${ticket.kitPackage}',
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
            const Divider(height: 20),
            Wrap(
              spacing: 16,
              runSpacing: 4,
              children: [
                Text('Hadir: ${formatDate(ticket.attendanceDate)}'),
                Text('Total: ${formatRupiah(ticket.total)}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}