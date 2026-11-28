import 'package:flutter/material.dart';

/// Data satu seminar / workshop.
class EventItem {
  final String id;
  final String title;
  final String speaker;
  final String category; // AI, Mobile, IoT, Cybersecurity
  final String location;
  final String description;
  final DateTime date; // hari pertama acara
  final int days; // durasi acara (hari)
  final int price; // dalam Rupiah, 0 = gratis
  final int quota;
  final Color color;
  final IconData icon;

  const EventItem({
    required this.id,
    required this.title,
    required this.speaker,
    required this.category,
    required this.location,
    required this.description,
    required this.date,
    required this.days,
    required this.price,
    required this.quota,
    required this.color,
    required this.icon,
  });

  DateTime get lastDate => date.add(Duration(days: days - 1));
}

/// Format Rupiah sederhana tanpa package intl.
String formatRupiah(int value) {
  if (value == 0) return 'Gratis';
  final s = value.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp $buf';
}

/// Format tanggal: 12 Mar 2026.
String formatDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
    'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
  ];
  return '${d.day} ${months[d.month - 1]} ${d.year}';
}