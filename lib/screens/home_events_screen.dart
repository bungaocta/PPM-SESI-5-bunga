import 'package:flutter/material.dart';

import '../data/sample_events.dart';
import '../models/event_item.dart';
import '../models/registration_ticket.dart';
import '../widgets/event_card.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/venue_map_viewer.dart';
import 'event_registration_screen.dart';
import 'registered_tickets_screen.dart';

/// Halaman utama dengan 3 tab (NavigationBar Material 3).
class HomeEventsScreen extends StatefulWidget {
  const HomeEventsScreen({super.key});

  @override
  State<HomeEventsScreen> createState() => _HomeEventsScreenState();
}

class _HomeEventsScreenState extends State<HomeEventsScreen> {
  int _tab = 0;
  String _category = 'Semua';
  bool _showMap = false;
  final List<RegistrationTicket> _tickets = [];

  static const _titles = [
    'Seminar & Workshop',
    'Galeri & Denah Venue',
    'Tiket Terdaftar',
  ];

  List<EventItem> get _filtered => _category == 'Semua'
      ? sampleEvents
      : sampleEvents.where((e) => e.category == _category).toList();

  Future<void> _openRegistration(EventItem event) async {
    final ticket = await Navigator.of(context).push<RegistrationTicket>(
      MaterialPageRoute(
        builder: (_) => EventRegistrationScreen(event: event),
      ),
    );
    if (ticket == null || !mounted) return;
    setState(() {
      _tickets.insert(0, ticket);
      _tab = 2;
    });
    _snack('Pendaftaran "${event.title}" berhasil!');
  }

  void _cancelTicket(RegistrationTicket ticket) {
    setState(() => _tickets.removeWhere((t) => t.id == ticket.id));
    _snack('Tiket ${ticket.code} dibatalkan.');
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  Future<void> _openFilterSheet() async {
    final result = await showFilterBottomSheet(
      context,
      categories: eventCategories,
      selected: _category,
    );
    if (result != null) setState(() => _category = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_tab])),
      body: IndexedStack(
        index: _tab,
        children: [
          _buildSeminarTab(),
          _buildGalleryTab(),
          RegisteredTicketsScreen(tickets: _tickets, onCancel: _cancelTicket),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.event_outlined),
            selectedIcon: Icon(Icons.event),
            label: 'Seminar',
          ),
          const NavigationDestination(
            icon: Icon(Icons.photo_library_outlined),
            selectedIcon: Icon(Icons.photo_library),
            label: 'Galeri',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _tickets.isNotEmpty,
              label: Text('${_tickets.length}'),
              child: const Icon(Icons.confirmation_number_outlined),
            ),
            selectedIcon: const Icon(Icons.confirmation_number),
            label: 'Tiket',
          ),
        ],
      ),
    );
  }

  // ---------- Tab 1: ListView.builder + filter ----------
  Widget _buildSeminarTab() {
    final events = _filtered;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 4, 0),
              child: Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final c in eventCategories)
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(c),
                                selected: _category == c,
                                onSelected: (_) =>
                                    setState(() => _category = c),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Filter kategori',
                    icon: const Icon(Icons.tune),
                    onPressed: _openFilterSheet,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${events.length} acara · kategori: $_category',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
            Expanded(
              child: events.isEmpty
                  ? const Center(child: Text('Tidak ada seminar.'))
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 12),
                      itemCount: events.length,
                      itemBuilder: (context, i) => EventCard(
                        event: events[i],
                        onTap: () => _openRegistration(events[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Tab 2: GridView.builder + InteractiveViewer ----------
  Widget _buildGalleryTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: SegmentedButton<bool>(
            segments: const [
              ButtonSegment(
                  value: false,
                  icon: Icon(Icons.grid_view),
                  label: Text('Poster')),
              ButtonSegment(
                  value: true, icon: Icon(Icons.map), label: Text('Denah')),
            ],
            selected: {_showMap},
            onSelectionChanged: (s) => setState(() => _showMap = s.first),
          ),
        ),
        Expanded(
          child: _showMap ? const VenueMapViewer() : _buildPosterGrid(),
        ),
      ],
    );
  }

  Widget _buildPosterGrid() {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: sampleEvents.length,
      itemBuilder: (context, i) {
        final e = sampleEvents[i];
        return Material(
          color: Colors.transparent,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [e.color, e.color.withValues(alpha: 0.65)],
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => _openRegistration(e),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(e.icon, color: Colors.white, size: 36),
                        const Spacer(),
                        Flexible(
                          child: Text(
                            e.category,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: Text(
                        e.title,
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Text(
                      formatDate(e.date),
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}