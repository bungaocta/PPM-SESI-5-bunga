import 'package:flutter/material.dart';

/// Denah venue yang bisa digeser & diperbesar (InteractiveViewer).
class VenueMapViewer extends StatefulWidget {
  const VenueMapViewer({super.key});

  @override
  State<VenueMapViewer> createState() => _VenueMapViewerState();
}

class _VenueMapViewerState extends State<VenueMapViewer> {
  static const double _mapW = 800;
  static const double _mapH = 520;

  final TransformationController _controller = TransformationController();
  bool _didFit = false;
  Size _viewSize = Size.zero;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _fit() {
    if (_viewSize.isEmpty) return;
    final s = (_viewSize.width / _mapW) < (_viewSize.height / _mapH)
        ? _viewSize.width / _mapW
        : _viewSize.height / _mapH;
    _controller.value = Matrix4.diagonal3Values(s, s, 1);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
          child: Row(
            children: [
              const Icon(Icons.pinch, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Geser dan cubit untuk memperbesar denah.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              IconButton(
                tooltip: 'Reset tampilan',
                icon: const Icon(Icons.center_focus_strong),
                onPressed: _fit,
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  _viewSize = constraints.biggest;
                  if (!_didFit) {
                    _didFit = true;
                    WidgetsBinding.instance
                        .addPostFrameCallback((_) => _fit());
                  }
                  return ColoredBox(
                    color: cs.surfaceContainerHighest,
                    child: InteractiveViewer(
                      transformationController: _controller,
                      constrained: false,
                      minScale: 0.1,
                      maxScale: 4,
                      boundaryMargin: const EdgeInsets.all(120),
                      child: SizedBox(
                        width: _mapW,
                        height: _mapH,
                        child: _buildPlan(cs),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPlan(ColorScheme cs) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: cs.surface,
              border: Border.all(color: cs.outline, width: 3),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        _room(40, 40, 420, 260, 'Main Hall\n(Seminar Utama)', cs.primaryContainer,
            cs.onPrimaryContainer, Icons.mic),
        _room(480, 40, 280, 120, 'Workshop A', cs.secondaryContainer,
            cs.onSecondaryContainer, Icons.computer),
        _room(480, 180, 280, 120, 'Workshop B', cs.secondaryContainer,
            cs.onSecondaryContainer, Icons.computer),
        _room(40, 330, 200, 150, 'Registrasi &\nSeminar Kit',
            cs.tertiaryContainer, cs.onTertiaryContainer, Icons.how_to_reg),
        _room(260, 330, 250, 150, 'Food Court', cs.tertiaryContainer,
            cs.onTertiaryContainer, Icons.restaurant),
        _room(530, 330, 100, 150, 'Toilet', cs.surfaceContainerHigh,
            cs.onSurface, Icons.wc),
        _room(650, 330, 110, 150, 'Pintu\nMasuk', cs.errorContainer,
            cs.onErrorContainer, Icons.door_front_door),
      ],
    );
  }

  Widget _room(double l, double t, double w, double h, String label, Color bg,
      Color fg, IconData icon) {
    return Positioned(
      left: l,
      top: t,
      width: w,
      height: h,
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: fg.withValues(alpha: 0.4)),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: fg, size: 32),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: fg, fontWeight: FontWeight.w600, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}