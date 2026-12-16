import 'package:campus_pulse_client/campus_pulse_client.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/pulse_theme.dart';

/// Modal sheet for inspecting a campus zone and submitting a live crowd check-in.
class ZoneCheckInSheet extends StatefulWidget {
  final CampusZone zone;
  final List<ZoneCheckIn> recentCheckIns;
  final Future<void> Function({
    required int crowdEstimate,
    required String noiseLevel,
    String? note,
  })
  onSubmit;

  const ZoneCheckInSheet({
    super.key,
    required this.zone,
    required this.recentCheckIns,
    required this.onSubmit,
  });

  @override
  State<ZoneCheckInSheet> createState() => _ZoneCheckInSheetState();
}

class _ZoneCheckInSheetState extends State<ZoneCheckInSheet> {
  static const _noiseOptions = ['Silent', 'Focused', 'Buzzing', 'Loud'];

  late double _crowdEstimate;
  late String _noiseLevel;
  final _noteController = TextEditingController();
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _crowdEstimate = widget.zone.crowdLevel.toDouble();
    _noiseLevel = _noiseOptions.contains(widget.zone.noiseLevel)
        ? widget.zone.noiseLevel
        : 'Focused';
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _submitting = true);
    try {
      await widget.onSubmit(
        crowdEstimate: _crowdEstimate.round(),
        noiseLevel: _noiseLevel,
        note: _noteController.text,
      );
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not send pulse: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final crowdInt = _crowdEstimate.round();
    final crowdColor = PulseColors.crowdColor(crowdInt);
    final zoneCheckIns = widget.recentCheckIns
        .where((c) => c.zoneId == widget.zone.id)
        .take(4)
        .toList();

    return Container(
      decoration: const BoxDecoration(
        color: PulseColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        border: Border(top: BorderSide(color: PulseColors.borderBright)),
      ),
      padding: EdgeInsets.fromLTRB(
        22,
        14,
        22,
        22 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: PulseColors.borderBright,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: crowdColor.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    widget.zone.buildingCode,
                    style: PulseTheme.mono(12, color: crowdColor),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.zone.name,
                    style: PulseTheme.display(20),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Broadcast live occupancy & vibe to students across campus.',
              style: const TextStyle(
                fontSize: 13,
                color: PulseColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'CROWD DENSITY',
                  style: PulseTheme.mono(11, color: PulseColors.textMuted),
                ),
                Text(
                  '$crowdInt% · ${PulseColors.crowdLabel(crowdInt)}',
                  style: PulseTheme.mono(13, color: crowdColor),
                ),
              ],
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: crowdColor,
                thumbColor: crowdColor,
                inactiveTrackColor: PulseColors.surfaceElevated,
              ),
              child: Slider(
                value: _crowdEstimate,
                min: 0,
                max: 100,
                divisions: 20,
                onChanged: (v) => setState(() => _crowdEstimate = v),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'ACOUSTIC VIBE',
              style: PulseTheme.mono(11, color: PulseColors.textMuted),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _noiseOptions.map((option) {
                final selected = option == _noiseLevel;
                return ChoiceChip(
                  label: Text(option),
                  selected: selected,
                  onSelected: (_) => setState(() => _noiseLevel = option),
                  selectedColor: PulseColors.lime.withValues(alpha: 0.2),
                  backgroundColor: PulseColors.surfaceElevated,
                  side: BorderSide(
                    color: selected ? PulseColors.lime : PulseColors.border,
                  ),
                  labelStyle: PulseTheme.mono(
                    12,
                    color: selected
                        ? PulseColors.lime
                        : PulseColors.textPrimary,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _noteController,
              maxLength: 120,
              decoration: const InputDecoration(
                labelText: 'Quick tip (optional)',
                hintText: 'e.g. Window outlets open, espresso line short',
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _submitting ? null : _submit,
                style: FilledButton.styleFrom(
                  backgroundColor: PulseColors.lime,
                  foregroundColor: const Color(0xFF0A1000),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: _submitting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.sensors_rounded),
                label: Text(
                  _submitting ? 'Broadcasting...' : 'Send Live Pulse',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
            if (zoneCheckIns.isNotEmpty) ...[
              const SizedBox(height: 22),
              Text(
                'RECENT CHECK-INS HERE',
                style: PulseTheme.mono(11, color: PulseColors.textMuted),
              ),
              const SizedBox(height: 10),
              for (final checkIn in zoneCheckIns)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: PulseColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: PulseColors.border),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${checkIn.crowdEstimate}%',
                        style: PulseTheme.mono(
                          12,
                          color: PulseColors.crowdColor(checkIn.crowdEstimate),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${checkIn.userName} · ${checkIn.noiseLevel} · ${formatRelativeTime(checkIn.createdAt)}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: PulseColors.textPrimary,
                              ),
                            ),
                            if (checkIn.note != null) ...[
                              const SizedBox(height: 3),
                              Text(
                                checkIn.note!,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: PulseColors.textSecondary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
