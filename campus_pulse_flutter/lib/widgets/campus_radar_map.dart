import 'dart:math' as math;

import 'package:campus_pulse_client/campus_pulse_client.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/pulse_theme.dart';

/// Interactive spatial campus radar showing live crowd heat halos and pulse rings.
class CampusRadarMap extends StatefulWidget {
  final List<CampusZone> zones;
  final int? selectedZoneId;
  final ValueChanged<CampusZone> onSelectZone;
  final ValueChanged<CampusZone> onCheckInZone;

  const CampusRadarMap({
    super.key,
    required this.zones,
    required this.selectedZoneId,
    required this.onSelectZone,
    required this.onCheckInZone,
  });

  @override
  State<CampusRadarMap> createState() => _CampusRadarMapState();
}

class _CampusRadarMapState extends State<CampusRadarMap>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedZone = widget.zones
        .where((z) => z.id == widget.selectedZoneId)
        .firstOrNull;

    return Container(
      decoration: BoxDecoration(
        color: PulseColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: PulseColors.border),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF10192A),
            Color(0xFF0A101C),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: PulseColors.lime.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: PulseColors.lime.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.radar_rounded,
                        size: 14,
                        color: PulseColors.lime,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'LIVE CAMPUS RADAR',
                        style: PulseTheme.mono(
                          11,
                          color: PulseColors.lime,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Text(
                  'Tap a node to pulse',
                  style: TextStyle(
                    fontSize: 12,
                    color: PulseColors.textSecondary.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 295,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height = constraints.maxHeight;
                return ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    children: [
                      AnimatedBuilder(
                        animation: _pulseController,
                        builder: (context, _) {
                          return CustomPaint(
                            size: Size(width, height),
                            painter: _RadarGridPainter(
                              zones: widget.zones,
                              selectedZoneId: widget.selectedZoneId,
                              progress: _pulseController.value,
                            ),
                          );
                        },
                      ),
                      for (final zone in widget.zones)
                        _buildZoneNode(zone, width, height),
                    ],
                  ),
                );
              },
            ),
          ),
          if (selectedZone != null) ...[
            const Divider(height: 1, color: PulseColors.border),
            _SelectedZoneBar(
              zone: selectedZone,
              onCheckIn: () => widget.onCheckInZone(selectedZone),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildZoneNode(CampusZone zone, double width, double height) {
    final isSelected = zone.id == widget.selectedZoneId;
    final color = PulseColors.crowdColor(zone.crowdLevel);
    final padX = 54.0;
    final padY = 36.0;
    final x = padX + zone.longitudeOffset.clamp(0.0, 1.0) * (width - padX * 2);
    final y = padY + zone.latitudeOffset.clamp(0.0, 1.0) * (height - padY * 2);

    return Positioned(
      left: x - 48,
      top: y - 24,
      child: GestureDetector(
        onTap: () => widget.onSelectZone(zone),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? color.withValues(alpha: 0.24)
                : const Color(0xE60B111E),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? color : color.withValues(alpha: 0.55),
              width: isSelected ? 1.8 : 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: isSelected ? 0.32 : 0.14),
                blurRadius: isSelected ? 16 : 8,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    zone.buildingCode,
                    style: PulseTheme.mono(
                      11,
                      color: PulseColors.textPrimary,
                      weight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${zone.crowdLevel}% · ${zone.noiseLevel}',
                    style: PulseTheme.mono(
                      10,
                      color: color,
                      weight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectedZoneBar extends StatelessWidget {
  final CampusZone zone;
  final VoidCallback onCheckIn;

  const _SelectedZoneBar({
    required this.zone,
    required this.onCheckIn,
  });

  @override
  Widget build(BuildContext context) {
    final color = PulseColors.crowdColor(zone.crowdLevel);
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          zone.buildingCode,
                          style: PulseTheme.mono(11, color: color),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            PulseColors.crowdLabel(zone.crowdLevel),
                            style: PulseTheme.mono(10, color: color),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      zone.name,
                      style: PulseTheme.display(17),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: onCheckIn,
                style: FilledButton.styleFrom(
                  backgroundColor: PulseColors.lime,
                  foregroundColor: const Color(0xFF0A1000),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.sensors_rounded, size: 17),
                label: const Text(
                  'Check In',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            zone.vibeSummary,
            style: const TextStyle(
              fontSize: 13,
              color: PulseColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _MiniMetric(
                icon: Icons.people_alt_rounded,
                label: '${zone.crowdLevel}% full',
                color: color,
              ),
              _MiniMetric(
                icon: Icons.graphic_eq_rounded,
                label: zone.noiseLevel,
                color: PulseColors.cyan,
              ),
              _MiniMetric(
                icon: Icons.chair_alt_rounded,
                label: '${zone.seatsAvailable} seats',
                color: PulseColors.emerald,
              ),
              _MiniMetric(
                icon: zone.powerOutlets
                    ? Icons.power_rounded
                    : Icons.park_rounded,
                label: zone.powerOutlets ? 'Outlets' : 'Open Air',
                color: PulseColors.violet,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MiniMetric({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: PulseColors.surfaceElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: PulseColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: PulseTheme.mono(11, color: PulseColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

class _RadarGridPainter extends CustomPainter {
  final List<CampusZone> zones;
  final int? selectedZoneId;
  final double progress;

  _RadarGridPainter({
    required this.zones,
    required this.selectedZoneId,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final gridPaint = Paint()
      ..color = PulseColors.border.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Subtle orthogonal campus grid lines
    const step = 38.0;
    for (double x = step; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Concentric radar rings around the campus center
    final ringPaint = Paint()
      ..color = PulseColors.cyan.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (final radius in [55.0, 105.0, 155.0, 210.0]) {
      canvas.drawCircle(center, radius, ringPaint);
    }

    // Sweeping radar beam
    final sweepAngle = progress * 2 * math.pi;
    final sweepRect = Rect.fromCircle(center: center, radius: 210);
    final sweepPaint = Paint()
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 0.45,
        transform: GradientRotation(sweepAngle),
        colors: [
          PulseColors.lime.withValues(alpha: 0.0),
          PulseColors.lime.withValues(alpha: 0.10),
        ],
      ).createShader(sweepRect);
    canvas.drawCircle(center, 210, sweepPaint);

    // Connecting campus footpaths between sequential zones
    if (zones.length >= 2) {
      final pathPaint = Paint()
        ..color = PulseColors.borderBright.withValues(alpha: 0.5)
        ..strokeWidth = 1.2
        ..style = PaintingStyle.stroke;
      final padX = 54.0;
      final padY = 36.0;
      for (var i = 0; i < zones.length - 1; i++) {
        final a = zones[i];
        final b = zones[i + 1];
        final p1 = Offset(
          padX + a.longitudeOffset.clamp(0.0, 1.0) * (size.width - padX * 2),
          padY + a.latitudeOffset.clamp(0.0, 1.0) * (size.height - padY * 2),
        );
        final p2 = Offset(
          padX + b.longitudeOffset.clamp(0.0, 1.0) * (size.width - padX * 2),
          padY + b.latitudeOffset.clamp(0.0, 1.0) * (size.height - padY * 2),
        );
        canvas.drawLine(p1, p2, pathPaint);
      }
    }

    // Zone crowd heat halos & pulsing sonar waves
    final padX = 54.0;
    final padY = 36.0;
    for (var i = 0; i < zones.length; i++) {
      final zone = zones[i];
      final pos = Offset(
        padX + zone.longitudeOffset.clamp(0.0, 1.0) * (size.width - padX * 2),
        padY + zone.latitudeOffset.clamp(0.0, 1.0) * (size.height - padY * 2),
      );
      final color = PulseColors.crowdColor(zone.crowdLevel);
      final haloRadius = 30.0 + (zone.crowdLevel / 100.0) * 34.0;

      final haloPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: 0.34),
            color.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromCircle(center: pos, radius: haloRadius));
      canvas.drawCircle(pos, haloRadius, haloPaint);

      final phase = (progress + i * 0.17) % 1.0;
      final waveRadius = 16.0 + phase * 38.0;
      final waveAlpha =
          (1.0 - phase) * (zone.id == selectedZoneId ? 0.65 : 0.38);
      final wavePaint = Paint()
        ..color = color.withValues(alpha: waveAlpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = zone.id == selectedZoneId ? 2.0 : 1.3;
      canvas.drawCircle(pos, waveRadius, wavePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _RadarGridPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.selectedZoneId != selectedZoneId ||
        oldDelegate.zones != zones;
  }
}
