import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/event_item.dart';
import '../models/registration_ticket.dart';

/// Formulir pendaftaran. Pop dengan [RegistrationTicket] jika sukses.
class EventRegistrationScreen extends StatefulWidget {
  final EventItem event;
  const EventRegistrationScreen({super.key, required this.event});

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameC = TextEditingController();
  final _nimC = TextEditingController();
  final _emailC = TextEditingController();
  final _waC = TextEditingController();
  final _dateC = TextEditingController();

  static const _types = ['Mahasiswa', 'Dosen', 'Umum'];
  static const _kits = {'Tanpa Kit': 0, 'Basic': 50000, 'Premium': 100000};

  String? _type;
  DateTime? _date;
  String _kit = 'Tanpa Kit';
  double _donation = 0;
  bool _loading = false;

  @override
  void dispose() {
    _nameC.dispose();
    _nimC.dispose();
    _emailC.dispose();
    _waC.dispose();
    _dateC.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final e = widget.event;
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? e.date,
      firstDate: e.date,
      lastDate: e.lastDate,
      helpText: 'Pilih tanggal kehadiran',
    );
    if (picked != null) {
      setState(() {
        _date = picked;
        _dateC.text = formatDate(picked);
      });
    }
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(
          content: Text('Periksa kembali isian formulir.'),
          behavior: SnackBarBehavior.floating,
        ));
      return;
    }

    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2)); // simulasi jaringan
    if (!mounted) return;

    final now = DateTime.now();
    final ticket = RegistrationTicket(
      id: now.microsecondsSinceEpoch.toString(),
      event: widget.event,
      name: _nameC.text.trim(),
      nim: _nimC.text.trim(),
      email: _emailC.text.trim(),
      whatsapp: _waC.text.trim(),
      participantType: _type!,
      attendanceDate: _date!,
      kitPackage: _kit,
      kitPrice: _kits[_kit]!,
      donation: _donation.round(),
      createdAt: now,
    );
    Navigator.of(context).pop(ticket);
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.event;
    final tt = Theme.of(context).textTheme;

    return PopScope(
      canPop: !_loading,
      child: Scaffold(
        appBar: AppBar(title: const Text('Pendaftaran Tiket')),
        body: Stack(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _EventSummary(event: e),
                        const SizedBox(height: 20),
                        Text('Data Peserta', style: tt.titleMedium),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _nameC,
                          textInputAction: TextInputAction.next,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'Nama Lengkap',
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) {
                            final s = v?.trim() ?? '';
                            if (s.isEmpty) return 'Nama wajib diisi';
                            if (s.length < 3) return 'Nama minimal 3 karakter';
                            if (!RegExp(r"^[a-zA-Z .'-]+$").hasMatch(s)) {
                              return 'Nama hanya boleh berisi huruf';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _nimC,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          decoration: const InputDecoration(
                            labelText: 'NIM',
                            prefixIcon: Icon(Icons.badge),
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) {
                            final s = v?.trim() ?? '';
                            if (s.isEmpty) return 'NIM wajib diisi';
                            if (s.length < 8 || s.length > 12) {
                              return 'NIM harus 8–12 digit angka';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _emailC,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email),
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) {
                            final s = v?.trim() ?? '';
                            if (s.isEmpty) return 'Email wajib diisi';
                            if (!RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$')
                                .hasMatch(s)) {
                              return 'Format email tidak valid';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _waC,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.done,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9+]'))
                          ],
                          decoration: const InputDecoration(
                            labelText: 'Nomor WhatsApp',
                            hintText: '08xxxxxxxxxx',
                            prefixIcon: Icon(Icons.chat),
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) {
                            final s = v?.trim() ?? '';
                            if (s.isEmpty) return 'Nomor WhatsApp wajib diisi';
                            if (!RegExp(r'^(\+62|62|0)8[0-9]{8,12}$')
                                .hasMatch(s)) {
                              return 'Gunakan format 08xx / +628xx (10–14 digit)';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        Text('Detail Pendaftaran', style: tt.titleMedium),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: _type,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Tipe Peserta',
                            prefixIcon: Icon(Icons.groups),
                            border: OutlineInputBorder(),
                          ),
                          items: [
                            for (final t in _types)
                              DropdownMenuItem(value: t, child: Text(t)),
                          ],
                          onChanged: (v) => setState(() => _type = v),
                          validator: (v) =>
                              v == null ? 'Pilih tipe peserta' : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _dateC,
                          readOnly: true,
                          onTap: _pickDate,
                          decoration: InputDecoration(
                            labelText: 'Tanggal Kehadiran',
                            hintText: 'Ketuk untuk memilih tanggal',
                            prefixIcon: const Icon(Icons.calendar_month),
                            border: const OutlineInputBorder(),
                            helperText:
                                'Tersedia: ${formatDate(e.date)} – ${formatDate(e.lastDate)}',
                          ),
                          validator: (_) =>
                              _date == null ? 'Pilih tanggal kehadiran' : null,
                        ),
                        const SizedBox(height: 20),
                        Text('Paket Seminar Kit', style: tt.titleMedium),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final k in _kits.entries)
                              ChoiceChip(
                                label: Text(k.value == 0
                                    ? k.key
                                    : '${k.key} (${formatRupiah(k.value)})'),
                                selected: _kit == k.key,
                                onSelected: (_) =>
                                    setState(() => _kit = k.key),
                              ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text('Donasi (opsional): ${formatRupiah(_donation.round())}',
                            style: tt.titleMedium),
                        Slider(
                          value: _donation,
                          min: 0,
                          max: 100000,
                          divisions: 20,
                          label: formatRupiah(_donation.round()),
                          onChanged: (v) => setState(() => _donation = v),
                        ),
                        FormField<bool>(
                          initialValue: false,
                          validator: (v) => v == true
                              ? null
                              : 'Anda harus menyetujui tata tertib',
                          builder: (state) => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CheckboxListTile(
                                contentPadding: EdgeInsets.zero,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                value: state.value,
                                onChanged: state.didChange,
                                title: const Text(
                                    'Saya menyetujui tata tertib acara.'),
                              ),
                              if (state.hasError)
                                Padding(
                                  padding: const EdgeInsets.only(left: 12),
                                  child: Text(
                                    state.errorText!,
                                    style: TextStyle(
                                      color:
                                          Theme.of(context).colorScheme.error,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _TotalBar(
                          total: e.price + _kits[_kit]! + _donation.round(),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: _loading ? null : _submit,
                            icon: _loading
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  )
                                : const Icon(Icons.send),
                            label: Text(_loading
                                ? 'Memproses...'
                                : 'Daftar Sekarang'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (_loading)
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.black26,
                  child: const Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _EventSummary extends StatelessWidget {
  final EventItem event;
  const _EventSummary({required this.event});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: event.color,
              child: Icon(event.icon, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.title,
                      style: tt.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text('${event.speaker} · ${event.location}',
                      style: tt.bodySmall),
                  const SizedBox(height: 6),
                  Text(event.description, style: tt.bodySmall),
                  const SizedBox(height: 6),
                  Text(
                    'Harga tiket: ${formatRupiah(event.price)} · Kuota ${event.quota}',
                    style: tt.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TotalBar extends StatelessWidget {
  final int total;
  const _TotalBar({required this.total});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text('Total pembayaran',
                style: TextStyle(color: cs.onPrimaryContainer)),
          ),
          Text(formatRupiah(total),
              style: TextStyle(
                  color: cs.onPrimaryContainer,
                  fontWeight: FontWeight.bold,
                  fontSize: 16)),
        ],
      ),
    );
  }
}