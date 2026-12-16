import 'dart:async';
import 'dart:math' as math;

import 'package:campus_pulse_client/campus_pulse_client.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/pulse_theme.dart';
import '../widgets/campus_radar_map.dart';
import '../widgets/create_signal_sheet.dart';
import '../widgets/signal_card.dart';
import '../widgets/zone_detail_sheet.dart';

/// Main real-time Campus Pulse command center.
class PulseHomeScreen extends StatefulWidget {
  const PulseHomeScreen({super.key});

  @override
  State<PulseHomeScreen> createState() => _PulseHomeScreenState();
}

class _PulseHomeScreenState extends State<PulseHomeScreen>
    with SingleTickerProviderStateMixin {
  late final String _guestKey;
  late final AnimationController _liveDotController;

  PulseSnapshot? _snapshot;
  bool _loading = true;
  String? _error;
  bool _streamConnected = false;

  int? _selectedZoneId;
  SignalCategory? _filterCategory;
  bool _filterBySelectedZone = false;
  int _mobileTabIndex = 0;
  String? _liveTickerMessage;

  StreamSubscription<PulseEvent>? _pulseSub;
  Timer? _reconnectTimer;
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    _guestKey =
        '${DateTime.now().microsecondsSinceEpoch}-${math.Random().nextInt(999999)}';
    _liveDotController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    client.auth.authInfoListenable.addListener(_onAuthChanged);
    _loadSnapshot();
    _connectStream();
  }

  @override
  void dispose() {
    _disposed = true;
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    _reconnectTimer?.cancel();
    _pulseSub?.cancel();
    _liveDotController.dispose();
    super.dispose();
  }

  void _onAuthChanged() {
    if (!mounted) return;
    setState(() {});
    _loadSnapshot(silent: true);
  }

  Future<void> _loadSnapshot({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final snap = await client.pulse.getSnapshot(guestKey: _guestKey);
      if (!mounted) return;
      setState(() {
        _snapshot = snap;
        _selectedZoneId ??= snap.zones.isNotEmpty ? snap.zones.first.id : null;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Unable to reach Campus Pulse server: $e';
      });
    }
  }

  void _connectStream() {
    if (_disposed) return;
    _pulseSub?.cancel();
    final stream = client.pulse.watchPulse();
    setState(() => _streamConnected = true);

    _pulseSub = stream.listen(
      _handlePulseEvent,
      onError: (_) {
        if (_disposed || !mounted) return;
        setState(() => _streamConnected = false);
        _scheduleReconnect();
      },
      onDone: () {
        if (_disposed || !mounted) return;
        setState(() => _streamConnected = false);
        _scheduleReconnect();
      },
    );
  }

  void _scheduleReconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 3), _connectStream);
  }

  void _handlePulseEvent(PulseEvent event) {
    final snap = _snapshot;
    if (snap == null || !mounted) return;

    final zones = List<CampusZone>.from(snap.zones);
    final signals = List<CampusSignal>.from(snap.signals);
    final checkIns = List<ZoneCheckIn>.from(snap.recentCheckIns);
    String? ticker;

    if (event.zone != null) {
      final idx = zones.indexWhere((z) => z.id == event.zone!.id);
      if (idx >= 0) {
        zones[idx] = event.zone!;
      } else {
        zones.add(event.zone!);
      }
      ticker =
          '${event.zone!.buildingCode} updated: ${event.zone!.crowdLevel}% · ${event.zone!.noiseLevel}';
    }

    if (event.checkIn != null) {
      checkIns.removeWhere((c) => c.id == event.checkIn!.id);
      checkIns.insert(0, event.checkIn!);
      if (checkIns.length > 15) checkIns.removeLast();
    }

    if (event.signal != null) {
      final idx = signals.indexWhere((s) => s.id == event.signal!.id);
      if (idx >= 0) {
        signals[idx] = event.signal!;
      } else {
        signals.insert(0, event.signal!);
        ticker =
            'New signal in ${event.signal!.zoneName}: ${event.signal!.title}';
      }
    }

    if (event.removedSignalId != null) {
      signals.removeWhere((s) => s.id == event.removedSignalId);
    }

    setState(() {
      _snapshot = snap.copyWith(
        zones: zones,
        signals: signals,
        recentCheckIns: checkIns,
        campusEnergyScore: event.campusEnergyScore,
        totalActiveStudents: event.totalActiveStudents,
      );
      if (ticker != null) {
        _liveTickerMessage = ticker;
      }
    });
  }

  Future<void> _openZoneCheckIn(CampusZone zone) async {
    final snap = _snapshot;
    if (snap == null) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ZoneCheckInSheet(
        zone: zone,
        recentCheckIns: snap.recentCheckIns,
        onSubmit:
            ({
              required int crowdEstimate,
              required String noiseLevel,
              String? note,
            }) async {
              await client.pulse.checkIn(
                zoneId: zone.id!,
                crowdEstimate: crowdEstimate,
                noiseLevel: noiseLevel,
                note: note,
              );
              if (mounted) {
                _showToast('Live pulse sent for ${zone.buildingCode}');
              }
            },
      ),
    );
  }

  Future<void> _openCreateSignal() async {
    final snap = _snapshot;
    if (snap == null || snap.zones.isEmpty) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CreateSignalSheet(
        zones: snap.zones,
        initialZoneId: _selectedZoneId,
        onSubmit:
            ({
              required int zoneId,
              required String title,
              required String description,
              required SignalCategory category,
              int? spotsLeft,
              required int durationMinutes,
            }) async {
              await client.pulse.createSignal(
                zoneId: zoneId,
                title: title,
                description: description,
                category: category,
                spotsLeft: spotsLeft,
                durationMinutes: durationMinutes,
              );
              if (mounted) {
                _showToast('Signal broadcast live across campus!');
              }
            },
      ),
    );
  }

  Future<void> _toggleBoost(CampusSignal signal) async {
    final snap = _snapshot;
    if (snap == null || signal.id == null) return;
    final id = signal.id!;
    final boosted = List<int>.from(snap.boostedSignalIds);
    if (boosted.contains(id)) {
      boosted.remove(id);
    } else {
      boosted.add(id);
    }
    setState(() {
      _snapshot = snap.copyWith(boostedSignalIds: boosted);
    });
    try {
      await client.pulse.toggleBoost(signalId: id, guestKey: _guestKey);
    } catch (e) {
      if (mounted) {
        _showToast('Could not boost signal: $e', isError: true);
        await _loadSnapshot(silent: true);
      }
    }
  }

  Future<void> _toggleRsvp(CampusSignal signal) async {
    final snap = _snapshot;
    if (snap == null || signal.id == null) return;
    final id = signal.id!;
    final rsvps = List<int>.from(snap.rsvpedSignalIds);
    if (rsvps.contains(id)) {
      rsvps.remove(id);
    } else {
      rsvps.add(id);
    }
    setState(() {
      _snapshot = snap.copyWith(rsvpedSignalIds: rsvps);
    });
    try {
      await client.pulse.toggleRsvp(signalId: id, guestKey: _guestKey);
    } catch (e) {
      if (mounted) {
        _showToast('Could not update RSVP: $e', isError: true);
        await _loadSnapshot(silent: true);
      }
    }
  }

  Future<void> _resolveSignal(CampusSignal signal) async {
    if (signal.id == null) return;
    try {
      await client.pulse.resolveSignal(signalId: signal.id!);
      if (mounted) _showToast('Signal marked as ended');
    } catch (e) {
      if (mounted) _showToast('Could not end signal: $e', isError: true);
    }
  }

  Future<void> _openAuthModal() async {
    if (client.auth.isAuthenticated) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: PulseColors.surface,
          title: Text('Campus Account', style: PulseTheme.display(20)),
          content: const Text(
            'You are signed in with Serverpod Auth. Your check-ins and flash signals are tied to your student profile.',
            style: TextStyle(color: PulseColors.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Keep Active'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: PulseColors.coral,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Sign Out'),
            ),
          ],
        ),
      );
      if (confirm == true) {
        await client.auth.signOutDevice();
        if (mounted) _showToast('Signed out');
      }
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: PulseColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: PulseColors.borderBright),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text('Student Sign In', style: PulseTheme.display(20)),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SignInWidget(
                  client: client,
                  onAuthenticated: () {
                    Navigator.of(ctx).pop();
                    _showToast('Signed in! Identity linked to your pulses.');
                  },
                  onError: (err) {
                    _showToast('Auth failed: $err', isError: true);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showToast(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError
            ? PulseColors.coral
            : PulseColors.surfaceElevated,
        content: Text(
          message,
          style: TextStyle(
            color: isError ? Colors.white : PulseColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  List<CampusSignal> _filteredSignals(PulseSnapshot snap) {
    return snap.signals.where((s) {
      if (_filterCategory != null && s.category != _filterCategory) {
        return false;
      }
      if (_filterBySelectedZone &&
          _selectedZoneId != null &&
          s.zoneId != _selectedZoneId) {
        return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 960;

    return Scaffold(
      body: SafeArea(
        child: _loading
            ? _buildLoadingState()
            : _error != null
            ? _buildErrorState()
            : _buildDashboard(isWide),
      ),
      floatingActionButton: _snapshot == null
          ? null
          : FloatingActionButton.extended(
              onPressed: _openCreateSignal,
              backgroundColor: PulseColors.lime,
              foregroundColor: const Color(0xFF0A1000),
              icon: const Icon(Icons.add_rounded),
              label: const Text(
                'Drop Signal',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
      bottomNavigationBar: isWide || _snapshot == null
          ? null
          : _MobileNavBar(
              index: _mobileTabIndex,
              onChanged: (idx) => setState(() => _mobileTabIndex = idx),
            ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: PulseColors.lime),
          const SizedBox(height: 16),
          Text(
            'SYNCING CAMPUS TELEMETRY...',
            style: PulseTheme.mono(12, color: PulseColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 42,
              color: PulseColors.coral,
            ),
            const SizedBox(height: 14),
            Text('Server Unreachable', style: PulseTheme.display(22)),
            const SizedBox(height: 8),
            Text(
              _error ?? '',
              textAlign: TextAlign.center,
              style: const TextStyle(color: PulseColors.textSecondary),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _loadSnapshot,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry Connection'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboard(bool isWide) {
    final snap = _snapshot!;
    final filteredSignals = _filteredSignals(snap);

    return Column(
      children: [
        _buildTopHeader(snap),
        if (_liveTickerMessage != null) _buildLiveTicker(),
        Expanded(
          child: RefreshIndicator(
            color: PulseColors.lime,
            onRefresh: () => _loadSnapshot(silent: true),
            child: isWide
                ? _buildWideBody(snap, filteredSignals)
                : _buildMobileBody(snap, filteredSignals),
          ),
        ),
      ],
    );
  }

  Widget _buildTopHeader(PulseSnapshot snap) {
    final isSignedIn = client.auth.isAuthenticated;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: PulseColors.border)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: PulseColors.lime.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: PulseColors.lime.withValues(alpha: 0.55),
              ),
            ),
            child: const Icon(
              Icons.podcasts_rounded,
              color: PulseColors.lime,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('CAMPUS PULSE', style: PulseTheme.display(20)),
                  const SizedBox(width: 8),
                  AnimatedBuilder(
                    animation: _liveDotController,
                    builder: (_, _) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color:
                            (_streamConnected
                                    ? PulseColors.lime
                                    : PulseColors.amber)
                                .withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  (_streamConnected
                                          ? PulseColors.lime
                                          : PulseColors.amber)
                                      .withValues(
                                        alpha:
                                            0.5 +
                                            0.5 * _liveDotController.value,
                                      ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            _streamConnected ? 'LIVE' : 'SYNC',
                            style: PulseTheme.mono(
                              10,
                              color: _streamConnected
                                  ? PulseColors.lime
                                  : PulseColors.amber,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const Text(
                'Real-time crowd density, study spots & flash signals',
                style: TextStyle(fontSize: 12, color: PulseColors.textMuted),
              ),
            ],
          ),
          const Spacer(),
          if (MediaQuery.of(context).size.width >= 600) ...[
            _HeaderTelemetryPill(
              label: 'ENERGY',
              value: '${snap.campusEnergyScore}/100',
              color: PulseColors.lime,
            ),
            const SizedBox(width: 10),
            _HeaderTelemetryPill(
              label: 'ACTIVE',
              value: '${snap.totalActiveStudents}',
              color: PulseColors.cyan,
            ),
            const SizedBox(width: 12),
          ],
          OutlinedButton.icon(
            onPressed: _openAuthModal,
            style: OutlinedButton.styleFrom(
              foregroundColor: isSignedIn
                  ? PulseColors.emerald
                  : PulseColors.textPrimary,
              side: BorderSide(
                color: isSignedIn
                    ? PulseColors.emerald.withValues(alpha: 0.6)
                    : PulseColors.borderBright,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            icon: Icon(
              isSignedIn
                  ? Icons.verified_user_rounded
                  : Icons.person_outline_rounded,
              size: 16,
            ),
            label: Text(
              isSignedIn ? 'Verified' : 'Sign In',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveTicker() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
      color: PulseColors.lime.withValues(alpha: 0.09),
      child: Row(
        children: [
          const Icon(Icons.bolt_rounded, size: 15, color: PulseColors.lime),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _liveTickerMessage!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PulseTheme.mono(11.5, color: PulseColors.lime),
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _liveTickerMessage = null),
            child: const Icon(
              Icons.close_rounded,
              size: 15,
              color: PulseColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWideBody(
    PulseSnapshot snap,
    List<CampusSignal> filteredSignals,
  ) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: ListView(
              children: [
                CampusRadarMap(
                  zones: snap.zones,
                  selectedZoneId: _selectedZoneId,
                  onSelectZone: (z) => setState(() => _selectedZoneId = z.id),
                  onCheckInZone: _openZoneCheckIn,
                ),
                const SizedBox(height: 18),
                _buildCheckInFeedSection(snap),
              ],
            ),
          ),
          const SizedBox(width: 22),
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSignalsHeader(snap, filteredSignals.length),
                const SizedBox(height: 12),
                _buildCategoryFilterBar(),
                const SizedBox(height: 14),
                Expanded(
                  child: _buildSignalsList(snap, filteredSignals),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileBody(
    PulseSnapshot snap,
    List<CampusSignal> filteredSignals,
  ) {
    if (_mobileTabIndex == 0) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        children: [
          _buildMobileEnergyStrip(snap),
          const SizedBox(height: 14),
          CampusRadarMap(
            zones: snap.zones,
            selectedZoneId: _selectedZoneId,
            onSelectZone: (z) => setState(() => _selectedZoneId = z.id),
            onCheckInZone: _openZoneCheckIn,
          ),
          const SizedBox(height: 16),
          for (final zone in snap.zones) _buildCompactZoneTile(zone),
        ],
      );
    }

    if (_mobileTabIndex == 1) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSignalsHeader(snap, filteredSignals.length),
            const SizedBox(height: 10),
            _buildCategoryFilterBar(),
            const SizedBox(height: 12),
            Expanded(child: _buildSignalsList(snap, filteredSignals)),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
      children: [_buildCheckInFeedSection(snap)],
    );
  }

  Widget _buildMobileEnergyStrip(PulseSnapshot snap) {
    return Row(
      children: [
        Expanded(
          child: _HeaderTelemetryPill(
            label: 'CAMPUS ENERGY',
            value: '${snap.campusEnergyScore}/100',
            color: PulseColors.lime,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _HeaderTelemetryPill(
            label: 'ACTIVE STUDENTS',
            value: '${snap.totalActiveStudents}',
            color: PulseColors.cyan,
          ),
        ),
      ],
    );
  }

  Widget _buildCompactZoneTile(CampusZone zone) {
    final color = PulseColors.crowdColor(zone.crowdLevel);
    final selected = zone.id == _selectedZoneId;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: PulseColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? color : PulseColors.border,
        ),
      ),
      child: ListTile(
        onTap: () {
          setState(() => _selectedZoneId = zone.id);
          _openZoneCheckIn(zone);
        },
        leading: Container(
          width: 48,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '${zone.crowdLevel}%',
            style: PulseTheme.mono(13, color: color),
          ),
        ),
        title: Text(
          zone.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '${zone.buildingCode} · ${zone.noiseLevel} · ${zone.seatsAvailable} seats',
          style: const TextStyle(
            fontSize: 12,
            color: PulseColors.textSecondary,
          ),
        ),
        trailing: const Icon(
          Icons.sensors_rounded,
          color: PulseColors.lime,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildSignalsHeader(PulseSnapshot snap, int count) {
    final selectedZone = snap.zones
        .where((z) => z.id == _selectedZoneId)
        .firstOrNull;
    return Row(
      children: [
        Text('FLASH SIGNALS ($count)', style: PulseTheme.display(18)),
        const Spacer(),
        if (selectedZone != null)
          FilterChip(
            label: Text('Only ${selectedZone.buildingCode}'),
            selected: _filterBySelectedZone,
            onSelected: (v) => setState(() => _filterBySelectedZone = v),
            selectedColor: PulseColors.cyan.withValues(alpha: 0.18),
            backgroundColor: PulseColors.surface,
            side: BorderSide(
              color: _filterBySelectedZone
                  ? PulseColors.cyan
                  : PulseColors.border,
            ),
            labelStyle: PulseTheme.mono(
              11,
              color: _filterBySelectedZone
                  ? PulseColors.cyan
                  : PulseColors.textSecondary,
            ),
          ),
      ],
    );
  }

  Widget _buildCategoryFilterBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: const Text('All'),
              selected: _filterCategory == null,
              onSelected: (_) => setState(() => _filterCategory = null),
              selectedColor: PulseColors.lime.withValues(alpha: 0.2),
              backgroundColor: PulseColors.surface,
              side: BorderSide(
                color: _filterCategory == null
                    ? PulseColors.lime
                    : PulseColors.border,
              ),
              labelStyle: PulseTheme.mono(
                11.5,
                color: _filterCategory == null
                    ? PulseColors.lime
                    : PulseColors.textSecondary,
              ),
            ),
          ),
          for (final category in SignalCategory.values)
            Builder(
              builder: (context) {
                final meta = SignalCategoryMeta.of(category);
                final selected = _filterCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    avatar: Icon(meta.icon, size: 14, color: meta.color),
                    label: Text(meta.label),
                    selected: selected,
                    onSelected: (_) => setState(() {
                      _filterCategory = selected ? null : category;
                    }),
                    selectedColor: meta.color.withValues(alpha: 0.2),
                    backgroundColor: PulseColors.surface,
                    side: BorderSide(
                      color: selected ? meta.color : PulseColors.border,
                    ),
                    labelStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: selected ? meta.color : PulseColors.textSecondary,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildSignalsList(
    PulseSnapshot snap,
    List<CampusSignal> filteredSignals,
  ) {
    if (filteredSignals.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.podcasts_rounded,
                size: 40,
                color: PulseColors.textMuted,
              ),
              const SizedBox(height: 12),
              Text(
                'No matching signals right now',
                style: PulseTheme.display(17),
              ),
              const SizedBox(height: 6),
              const Text(
                'Tap "Drop Signal" to rally students or share an open spot.',
                textAlign: TextAlign.center,
                style: TextStyle(color: PulseColors.textSecondary),
              ),
            ],
          ),
        ),
      );
    }

    final currentUserId = client.auth.authInfo?.authUserId;
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 92),
      itemCount: filteredSignals.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final signal = filteredSignals[index];
        final canResolve =
            signal.authorUserId == null ||
            (currentUserId != null && signal.authorUserId == currentUserId);
        return SignalCard(
          signal: signal,
          isBoosted: snap.boostedSignalIds.contains(signal.id),
          isRsvped: snap.rsvpedSignalIds.contains(signal.id),
          canResolve: canResolve,
          onToggleBoost: () => _toggleBoost(signal),
          onToggleRsvp: () => _toggleRsvp(signal),
          onResolve: () => _resolveSignal(signal),
        );
      },
    );
  }

  Widget _buildCheckInFeedSection(PulseSnapshot snap) {
    final zoneById = {for (final z in snap.zones) z.id: z};
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: PulseColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: PulseColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.history_toggle_off_rounded,
                size: 16,
                color: PulseColors.cyan,
              ),
              const SizedBox(width: 8),
              Text('RECENT CAMPUS PULSES', style: PulseTheme.mono(12)),
            ],
          ),
          const SizedBox(height: 12),
          if (snap.recentCheckIns.isEmpty)
            const Text(
              'No check-ins yet — tap a zone to broadcast the first pulse.',
              style: TextStyle(color: PulseColors.textSecondary),
            )
          else
            for (final item in snap.recentCheckIns.take(6))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: PulseColors.crowdColor(
                          item.crowdEstimate,
                        ).withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        zoneById[item.zoneId]?.buildingCode ?? 'ZONE',
                        style: PulseTheme.mono(
                          10.5,
                          color: PulseColors.crowdColor(item.crowdEstimate),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${item.userName} · ${item.crowdEstimate}% (${item.noiseLevel}) · ${formatRelativeTime(item.createdAt)}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (item.note != null)
                            Text(
                              item.note!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: PulseColors.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}

class _HeaderTelemetryPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _HeaderTelemetryPill({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: PulseColors.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: PulseColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: PulseTheme.mono(10, color: PulseColors.textMuted),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: PulseTheme.mono(13, color: color, weight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _MobileNavBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;

  const _MobileNavBar({required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      backgroundColor: PulseColors.surface,
      indicatorColor: PulseColors.lime.withValues(alpha: 0.18),
      selectedIndex: index,
      onDestinationSelected: onChanged,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.radar_rounded),
          label: 'Radar',
        ),
        NavigationDestination(
          icon: Icon(Icons.campaign_rounded),
          label: 'Signals',
        ),
        NavigationDestination(
          icon: Icon(Icons.timeline_rounded),
          label: 'Feed',
        ),
      ],
    );
  }
}
