import 'package:campus_pulse_client/campus_pulse_client.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/pulse_theme.dart';

/// Modal bottom sheet to broadcast a new time-boxed flash signal.
class CreateSignalSheet extends StatefulWidget {
  final List<CampusZone> zones;
  final int? initialZoneId;
  final Future<void> Function({
    required int zoneId,
    required String title,
    required String description,
    required SignalCategory category,
    int? spotsLeft,
    required int durationMinutes,
  })
  onSubmit;

  const CreateSignalSheet({
    super.key,
    required this.zones,
    required this.initialZoneId,
    required this.onSubmit,
  });

  @override
  State<CreateSignalSheet> createState() => _CreateSignalSheetState();
}

class _CreateSignalSheetState extends State<CreateSignalSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _spotsController = TextEditingController(text: '4');

  late int _zoneId;
  SignalCategory _category = SignalCategory.studySquad;
  int _durationMinutes = 90;
  bool _limitSpots = true;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _zoneId = widget.initialZoneId ?? widget.zones.first.id!;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _spotsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    try {
      final parsedSpots = _limitSpots
          ? int.tryParse(_spotsController.text.trim())
          : null;
      await widget.onSubmit(
        zoneId: _zoneId,
        title: _titleController.text.trim(),
        description: _descController.text.trim(),
        category: _category,
        spotsLeft: parsedSpots,
        durationMinutes: _durationMinutes,
      );
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not drop signal: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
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
      child: Form(
        key: _formKey,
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
              Text(
                'Drop a Live Campus Signal',
                style: PulseTheme.display(22),
              ),
              const SizedBox(height: 4),
              const Text(
                'Instant broadcast to everyone connected on campus.',
                style: TextStyle(
                  fontSize: 13,
                  color: PulseColors.textSecondary,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'SIGNAL TYPE',
                style: PulseTheme.mono(11, color: PulseColors.textMuted),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: SignalCategory.values.map((cat) {
                  final meta = SignalCategoryMeta.of(cat);
                  final selected = cat == _category;
                  return ChoiceChip(
                    avatar: Icon(meta.icon, size: 15, color: meta.color),
                    label: Text(meta.label),
                    selected: selected,
                    onSelected: (_) => setState(() => _category = cat),
                    selectedColor: meta.color.withValues(alpha: 0.2),
                    backgroundColor: PulseColors.surfaceElevated,
                    side: BorderSide(
                      color: selected ? meta.color : PulseColors.border,
                    ),
                    labelStyle: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: selected ? meta.color : PulseColors.textPrimary,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                initialValue: _zoneId,
                dropdownColor: PulseColors.surfaceElevated,
                decoration: const InputDecoration(labelText: 'Campus Zone'),
                items: widget.zones
                    .map(
                      (z) => DropdownMenuItem<int>(
                        value: z.id!,
                        child: Text('${z.buildingCode} · ${z.name}'),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _zoneId = v);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                maxLength: 90,
                decoration: const InputDecoration(
                  labelText: 'Headline',
                  hintText: 'e.g. Calc III sprint or Free bagels in Atrium',
                ),
                validator: (v) {
                  final len = (v ?? '').trim().length;
                  if (len < 3) return 'Enter at least 3 characters.';
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _descController,
                maxLines: 2,
                maxLength: 280,
                decoration: const InputDecoration(
                  labelText: 'Details',
                  hintText:
                      'Exact table/floor, what to bring, or how to spot you',
                ),
                validator: (v) {
                  final len = (v ?? '').trim().length;
                  if (len < 3) return 'Enter at least 3 characters.';
                  return null;
                },
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Cap spots',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      activeThumbColor: PulseColors.lime,
                      value: _limitSpots,
                      onChanged: (v) => setState(() => _limitSpots = v),
                    ),
                  ),
                  if (_limitSpots)
                    SizedBox(
                      width: 96,
                      child: TextFormField(
                        controller: _spotsController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Spots'),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'AUTO-EXPIRE AFTER',
                style: PulseTheme.mono(11, color: PulseColors.textMuted),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [30, 60, 90, 180].map((mins) {
                  final selected = _durationMinutes == mins;
                  final label = mins >= 60 ? '${mins ~/ 60}h' : '${mins}m';
                  return ChoiceChip(
                    label: Text(label),
                    selected: selected,
                    onSelected: (_) => setState(() => _durationMinutes = mins),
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
              const SizedBox(height: 18),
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
                      : const Icon(Icons.campaign_rounded),
                  label: Text(
                    _submitting ? 'Dropping Signal...' : 'Broadcast Signal',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
