import 'package:flutter/material.dart';

import '../models/event_item.dart';

const List<String> eventCategories = [
  'Semua',
  'AI',
  'Mobile',
  'IoT',
  'Cybersecurity',
];

DateTime _day(int offset) {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day).add(Duration(days: offset));
}

final List<EventItem> sampleEvents = [
  EventItem(
    id: 'e1',
    title: 'Generative AI untuk Produktivitas Mahasiswa',
    speaker: 'Dr. Rina Kartika',
    category: 'AI',
    location: 'Main Hall',
    description:
        'Pengenalan large language model, prompt engineering, dan etika penggunaan AI generatif di dunia kampus.',
    date: _day(7),
    days: 1,
    price: 0,
    quota: 200,
    color: const Color(0xFF6A1B9A),
    icon: Icons.psychology,
  ),
  EventItem(
    id: 'e2',
    title: 'Workshop Computer Vision dengan TensorFlow Lite',
    speaker: 'Ir. Bagas Pratama, M.Kom.',
    category: 'AI',
    location: 'Workshop A',
    description:
        'Membangun model klasifikasi gambar dan menjalankannya di perangkat mobile.',
    date: _day(10),
    days: 2,
    price: 75000,
    quota: 40,
    color: const Color(0xFF8E24AA),
    icon: Icons.image_search,
  ),
  EventItem(
    id: 'e3',
    title: 'Flutter Masterclass: Responsive UI & Material 3',
    speaker: 'Sinta Maharani',
    category: 'Mobile',
    location: 'Workshop B',
    description:
        'Membangun antarmuka adaptif dengan Material 3, LayoutBuilder, dan best practice state management.',
    date: _day(12),
    days: 2,
    price: 50000,
    quota: 60,
    color: const Color(0xFF0277BD),
    icon: Icons.phone_android,
  ),
  EventItem(
    id: 'e4',
    title: 'Seminar Karier Mobile Developer 2026',
    speaker: 'Andi Wijaya',
    category: 'Mobile',
    location: 'Main Hall',
    description:
        'Peta jalan karier, portofolio, dan tips lolos wawancara sebagai mobile developer.',
    date: _day(15),
    days: 1,
    price: 0,
    quota: 250,
    color: const Color(0xFF0288D1),
    icon: Icons.work_outline,
  ),
  EventItem(
    id: 'e5',
    title: 'IoT Smart Home dengan ESP32 dan MQTT',
    speaker: 'Prof. Dedi Hartono',
    category: 'IoT',
    location: 'Workshop A',
    description:
        'Praktik merangkai sensor, mengirim data ke broker MQTT, dan membuat dashboard monitoring.',
    date: _day(18),
    days: 2,
    price: 100000,
    quota: 30,
    color: const Color(0xFF2E7D32),
    icon: Icons.memory,
  ),
  EventItem(
    id: 'e6',
    title: 'Smart Agriculture: IoT untuk Pertanian Nusantara',
    speaker: 'Maya Lestari, S.T.',
    category: 'IoT',
    location: 'Main Hall',
    description:
        'Studi kasus penerapan sensor kelembapan dan LoRa pada lahan pertanian skala menengah.',
    date: _day(21),
    days: 1,
    price: 25000,
    quota: 150,
    color: const Color(0xFF43A047),
    icon: Icons.eco,
  ),
  EventItem(
    id: 'e7',
    title: 'Dasar Ethical Hacking dan Penetration Testing',
    speaker: 'Rizky Fadhillah, CEH',
    category: 'Cybersecurity',
    location: 'Workshop B',
    description:
        'Metodologi pentest, reconnaissance, dan pelaporan temuan kerentanan secara bertanggung jawab.',
    date: _day(24),
    days: 3,
    price: 125000,
    quota: 35,
    color: const Color(0xFFC62828),
    icon: Icons.security,
  ),
  EventItem(
    id: 'e8',
    title: 'Keamanan Aplikasi Mobile (OWASP MASVS)',
    speaker: 'Nadia Putri',
    category: 'Cybersecurity',
    location: 'Main Hall',
    description:
        'Menelaah celah umum pada aplikasi mobile dan cara menutupnya sejak tahap desain.',
    date: _day(28),
    days: 1,
    price: 0,
    quota: 180,
    color: const Color(0xFFD84315),
    icon: Icons.lock_outline,
  ),
];