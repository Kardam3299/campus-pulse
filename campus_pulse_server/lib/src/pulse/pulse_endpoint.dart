import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Real-time Campus Pulse endpoint managing campus zones, live check-ins,
/// flash signals, and WebSocket event streams.
class PulseEndpoint extends Endpoint {
  static const _pulseChannel = 'campus_pulse_events';
  static const _validNoiseLevels = {'Silent', 'Focused', 'Buzzing', 'Loud'};

  /// Returns a full snapshot of campus zones, active flash signals, recent
  /// check-ins, and the current user's reaction state.
  Future<PulseSnapshot> getSnapshot(
    Session session, {
    String? guestKey,
  }) async {
    await _ensureSeeded(session);
    return _buildSnapshot(session, guestKey: guestKey);
  }

  /// Subscribes to live Campus Pulse events broadcast across connected clients.
  Stream<PulseEvent> watchPulse(Session session) async* {
    final stream = session.messages.createStream<PulseEvent>(_pulseChannel);
    await for (final event in stream) {
      yield event;
    }
  }

  /// Submits a live crowd & vibe check-in for a campus zone and broadcasts
  /// the updated zone telemetry to all connected subscribers.
  Future<CampusZone> checkIn(
    Session session, {
    required int zoneId,
    required int crowdEstimate,
    required String noiseLevel,
    String? note,
    String? displayName,
  }) async {
    await _ensureSeeded(session);

    if (crowdEstimate < 0 || crowdEstimate > 100) {
      throw PulseException(
        message: 'Crowd estimate must be between 0 and 100.',
        code: 'INVALID_CROWD',
      );
    }
    if (!_validNoiseLevels.contains(noiseLevel)) {
      throw PulseException(
        message: 'Noise level must be Silent, Focused, Buzzing, or Loud.',
        code: 'INVALID_NOISE',
      );
    }

    final zone = await CampusZone.db.findById(session, zoneId);
    if (zone == null) {
      throw PulseException(
        message: 'Campus zone not found.',
        code: 'ZONE_NOT_FOUND',
      );
    }

    final identity = await _resolveIdentity(session, displayName: displayName);
    final trimmedNote = note?.trim();
    final safeNote = (trimmedNote == null || trimmedNote.isEmpty)
        ? null
        : trimmedNote;

    final now = DateTime.now().toUtc();
    final blendedCrowd = ((zone.crowdLevel * 2 + crowdEstimate) / 3).round();
    final updatedSeats = (100 - blendedCrowd) ~/ 2;
    final vibeSummary = _summarizeVibe(blendedCrowd, noiseLevel);

    late ZoneCheckIn savedCheckIn;
    late CampusZone updatedZone;

    await session.db.transaction((tx) async {
      savedCheckIn = await ZoneCheckIn.db.insertRow(
        session,
        ZoneCheckIn(
          zoneId: zoneId,
          userId: identity.userId,
          userName: identity.displayName,
          crowdEstimate: crowdEstimate,
          noiseLevel: noiseLevel,
          note: safeNote,
          createdAt: now,
        ),
        transaction: tx,
      );

      updatedZone = await CampusZone.db.updateRow(
        session,
        zone.copyWith(
          crowdLevel: blendedCrowd,
          noiseLevel: noiseLevel,
          seatsAvailable: updatedSeats,
          activeCheckIns: zone.activeCheckIns + 1,
          vibeSummary: vibeSummary,
          updatedAt: now,
        ),
        transaction: tx,
      );
    });

    final metrics = await _computeMetrics(session);
    await session.messages.postMessage(
      _pulseChannel,
      PulseEvent(
        eventType: 'zone_updated',
        zone: updatedZone,
        checkIn: savedCheckIn,
        campusEnergyScore: metrics.energyScore,
        totalActiveStudents: metrics.activeStudents,
        timestamp: now,
      ),
    );

    return updatedZone;
  }

  /// Creates a new time-boxed flash signal in a campus zone.
  Future<CampusSignal> createSignal(
    Session session, {
    required int zoneId,
    required String title,
    required String description,
    required SignalCategory category,
    int? spotsLeft,
    int durationMinutes = 90,
    String? displayName,
  }) async {
    await _ensureSeeded(session);

    final cleanTitle = title.trim();
    final cleanDesc = description.trim();
    if (cleanTitle.length < 3 || cleanTitle.length > 90) {
      throw PulseException(
        message: 'Signal title must be between 3 and 90 characters.',
        code: 'INVALID_TITLE',
      );
    }
    if (cleanDesc.length < 3 || cleanDesc.length > 280) {
      throw PulseException(
        message: 'Description must be between 3 and 280 characters.',
        code: 'INVALID_DESCRIPTION',
      );
    }

    final zone = await CampusZone.db.findById(session, zoneId);
    if (zone == null) {
      throw PulseException(
        message: 'Campus zone not found.',
        code: 'ZONE_NOT_FOUND',
      );
    }

    final clampedDuration = durationMinutes.clamp(15, 360);
    final identity = await _resolveIdentity(session, displayName: displayName);
    final now = DateTime.now().toUtc();

    final created = await CampusSignal.db.insertRow(
      session,
      CampusSignal(
        zoneId: zoneId,
        zoneName: zone.name,
        title: cleanTitle,
        description: cleanDesc,
        category: category,
        authorUserId: identity.userId,
        authorName: identity.displayName,
        boostCount: 1,
        rsvpCount: 1,
        spotsLeft: spotsLeft != null && spotsLeft > 0 ? spotsLeft : null,
        expiresAt: now.add(Duration(minutes: clampedDuration)),
        createdAt: now,
        isActive: true,
      ),
    );

    final metrics = await _computeMetrics(session);
    await session.messages.postMessage(
      _pulseChannel,
      PulseEvent(
        eventType: 'signal_created',
        signal: created,
        campusEnergyScore: metrics.energyScore,
        totalActiveStudents: metrics.activeStudents,
        timestamp: now,
      ),
    );

    return created;
  }

  /// Toggles an upvote boost on a flash signal for the current user or guest.
  Future<CampusSignal> toggleBoost(
    Session session, {
    required int signalId,
    String? guestKey,
  }) async {
    return _toggleReaction(
      session,
      signalId: signalId,
      reactionType: 'boost',
      guestKey: guestKey,
    );
  }

  /// Toggles a live RSVP ("Heading there") on a flash signal.
  Future<CampusSignal> toggleRsvp(
    Session session, {
    required int signalId,
    String? guestKey,
  }) async {
    return _toggleReaction(
      session,
      signalId: signalId,
      reactionType: 'rsvp',
      guestKey: guestKey,
    );
  }

  /// Marks a flash signal as resolved/ended and notifies connected clients.
  Future<void> resolveSignal(
    Session session, {
    required int signalId,
  }) async {
    final signal = await CampusSignal.db.findById(session, signalId);
    if (signal == null) {
      throw PulseException(
        message: 'Signal not found.',
        code: 'SIGNAL_NOT_FOUND',
      );
    }

    final authUserId = session.authenticated?.authUserId;
    if (signal.authorUserId != null &&
        authUserId != null &&
        signal.authorUserId != authUserId) {
      throw PulseException(
        message: 'Only the creator can end this signal.',
        code: 'FORBIDDEN',
      );
    }

    await CampusSignal.db.updateRow(
      session,
      signal.copyWith(isActive: false),
    );

    final metrics = await _computeMetrics(session);
    await session.messages.postMessage(
      _pulseChannel,
      PulseEvent(
        eventType: 'signal_removed',
        removedSignalId: signalId,
        campusEnergyScore: metrics.energyScore,
        totalActiveStudents: metrics.activeStudents,
        timestamp: DateTime.now().toUtc(),
      ),
    );
  }

  Future<CampusSignal> _toggleReaction(
    Session session, {
    required int signalId,
    required String reactionType,
    String? guestKey,
  }) async {
    final actorKey = _resolveActorKey(session, guestKey: guestKey);
    final now = DateTime.now().toUtc();

    late CampusSignal updatedSignal;
    await session.db.transaction((tx) async {
      final signal = await CampusSignal.db.findById(
        session,
        signalId,
        transaction: tx,
      );
      if (signal == null || !signal.isActive) {
        throw PulseException(
          message: 'Signal is no longer active.',
          code: 'SIGNAL_INACTIVE',
        );
      }

      final existing = await SignalReaction.db.findFirstRow(
        session,
        where: (t) =>
            t.signalId.equals(signalId) &
            t.actorKey.equals(actorKey) &
            t.reactionType.equals(reactionType),
        transaction: tx,
      );

      var nextBoost = signal.boostCount;
      var nextRsvp = signal.rsvpCount;
      var nextSpots = signal.spotsLeft;

      if (existing != null) {
        await SignalReaction.db.deleteRow(session, existing, transaction: tx);
        if (reactionType == 'boost') {
          nextBoost = (nextBoost - 1).clamp(0, 999999);
        } else {
          nextRsvp = (nextRsvp - 1).clamp(0, 999999);
          if (nextSpots != null) nextSpots += 1;
        }
      } else {
        await SignalReaction.db.insertRow(
          session,
          SignalReaction(
            signalId: signalId,
            actorKey: actorKey,
            reactionType: reactionType,
            createdAt: now,
          ),
          transaction: tx,
        );
        if (reactionType == 'boost') {
          nextBoost += 1;
        } else {
          nextRsvp += 1;
          if (nextSpots != null && nextSpots > 0) nextSpots -= 1;
        }
      }

      updatedSignal = await CampusSignal.db.updateRow(
        session,
        signal.copyWith(
          boostCount: nextBoost,
          rsvpCount: nextRsvp,
          spotsLeft: nextSpots,
        ),
        transaction: tx,
      );
    });

    final metrics = await _computeMetrics(session);
    await session.messages.postMessage(
      _pulseChannel,
      PulseEvent(
        eventType: 'signal_updated',
        signal: updatedSignal,
        campusEnergyScore: metrics.energyScore,
        totalActiveStudents: metrics.activeStudents,
        timestamp: now,
      ),
    );

    return updatedSignal;
  }

  Future<PulseSnapshot> _buildSnapshot(
    Session session, {
    String? guestKey,
  }) async {
    final now = DateTime.now().toUtc();
    final zones = await CampusZone.db.find(
      session,
      orderBy: (t) => t.buildingCode,
    );
    final signals = await CampusSignal.db.find(
      session,
      where: (t) => t.isActive.equals(true) & (t.expiresAt > now),
      orderByList: (t) => [t.boostCount.desc(), t.createdAt.desc()],
    );
    final recentCheckIns = await ZoneCheckIn.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: 12,
    );

    final actorKey = _resolveActorKey(session, guestKey: guestKey);
    final reactions = await SignalReaction.db.find(
      session,
      where: (t) => t.actorKey.equals(actorKey),
    );

    final boostedIds = <int>[];
    final rsvpedIds = <int>[];
    for (final r in reactions) {
      if (r.reactionType == 'boost') {
        boostedIds.add(r.signalId);
      } else if (r.reactionType == 'rsvp') {
        rsvpedIds.add(r.signalId);
      }
    }

    final metrics = _metricsFromZonesAndSignals(zones, signals);
    return PulseSnapshot(
      zones: zones,
      signals: signals,
      recentCheckIns: recentCheckIns,
      boostedSignalIds: boostedIds,
      rsvpedSignalIds: rsvpedIds,
      campusEnergyScore: metrics.energyScore,
      totalActiveStudents: metrics.activeStudents,
    );
  }

  Future<({int energyScore, int activeStudents})> _computeMetrics(
    Session session,
  ) async {
    final now = DateTime.now().toUtc();
    final zones = await CampusZone.db.find(session);
    final signals = await CampusSignal.db.find(
      session,
      where: (t) => t.isActive.equals(true) & (t.expiresAt > now),
    );
    return _metricsFromZonesAndSignals(zones, signals);
  }

  ({int energyScore, int activeStudents}) _metricsFromZonesAndSignals(
    List<CampusZone> zones,
    List<CampusSignal> signals,
  ) {
    if (zones.isEmpty) return (energyScore: 0, activeStudents: 0);
    final avgCrowd =
        zones.fold<int>(0, (sum, z) => sum + z.crowdLevel) / zones.length;
    final totalCheckIns = zones.fold<int>(
      0,
      (sum, z) => sum + z.activeCheckIns,
    );
    final signalBoost = (signals.length * 4).clamp(0, 20);
    final energy = (avgCrowd * 0.8 + signalBoost).round().clamp(0, 100);
    final activeStudents =
        totalCheckIns * 3 + signals.fold<int>(0, (s, x) => s + x.rsvpCount);
    return (energyScore: energy, activeStudents: activeStudents);
  }

  String _resolveActorKey(Session session, {String? guestKey}) {
    final authId = session.authenticated?.authUserId;
    if (authId != null) return 'user:$authId';
    final cleanGuest = guestKey?.trim();
    if (cleanGuest != null && cleanGuest.isNotEmpty) {
      return 'guest:$cleanGuest';
    }
    return 'guest:anonymous';
  }

  Future<({UuidValue? userId, String displayName})> _resolveIdentity(
    Session session, {
    String? displayName,
  }) async {
    final authId = session.authenticated?.authUserId;
    if (authId != null) {
      try {
        final profile = await session.authenticated?.userProfile(session);
        final resolved = profile?.fullName ?? profile?.userName;
        if (resolved != null && resolved.trim().isNotEmpty) {
          return (userId: authId, displayName: resolved.trim());
        }
      } catch (_) {
        // Test sessions using AuthenticationOverride may not have a user profile row.
      }
      final fallback = displayName?.trim();
      return (
        userId: authId,
        displayName: (fallback != null && fallback.isNotEmpty)
            ? fallback
            : 'Verified Student',
      );
    }

    final clean = displayName?.trim();
    return (
      userId: null,
      displayName: (clean != null && clean.isNotEmpty)
          ? clean
          : 'Campus Explorer',
    );
  }

  String _summarizeVibe(int crowd, String noise) {
    if (crowd >= 80) return 'Peak energy — scarce seating, $noise vibe';
    if (crowd >= 55) return 'Lively flow — moderate tables, $noise acoustics';
    if (crowd >= 30) return 'Sweet spot — steady focus, $noise atmosphere';
    return 'Wide open — prime desks free, $noise calm';
  }

  Future<void> _ensureSeeded(Session session) async {
    final count = await CampusZone.db.count(session);
    if (count > 0) return;

    final now = DateTime.now().toUtc();
    final zones = await CampusZone.db.insert(session, [
      CampusZone(
        name: 'North Library Quiet Wing',
        buildingCode: 'LIB-3',
        category: 'study',
        crowdLevel: 38,
        noiseLevel: 'Silent',
        seatsAvailable: 34,
        powerOutlets: true,
        activeCheckIns: 19,
        vibeSummary: 'Deep focus pods & fast outlets open near windows',
        latitudeOffset: 0.22,
        longitudeOffset: 0.24,
        updatedAt: now.subtract(const Duration(minutes: 4)),
      ),
      CampusZone(
        name: 'Student Union Espresso Bar',
        buildingCode: 'UNION',
        category: 'social',
        crowdLevel: 84,
        noiseLevel: 'Buzzing',
        seatsAvailable: 6,
        powerOutlets: true,
        activeCheckIns: 42,
        vibeSummary: 'High energy pre-demo sprint & coffee line moving fast',
        latitudeOffset: 0.52,
        longitudeOffset: 0.48,
        updatedAt: now.subtract(const Duration(minutes: 2)),
      ),
      CampusZone(
        name: 'ProtoLab & Robotics Bay',
        buildingCode: 'LAB-2',
        category: 'lab',
        crowdLevel: 62,
        noiseLevel: 'Focused',
        seatsAvailable: 14,
        powerOutlets: true,
        activeCheckIns: 27,
        vibeSummary: '3D printers humming, soldering benches mostly clear',
        latitudeOffset: 0.74,
        longitudeOffset: 0.28,
        updatedAt: now.subtract(const Duration(minutes: 6)),
      ),
      CampusZone(
        name: 'Innovation Quad Lawn',
        buildingCode: 'QUAD',
        category: 'outdoor',
        crowdLevel: 51,
        noiseLevel: 'Buzzing',
        seatsAvailable: 28,
        powerOutlets: false,
        activeCheckIns: 31,
        vibeSummary: 'Breezy golden hour tables & acoustic guitar circle',
        latitudeOffset: 0.44,
        longitudeOffset: 0.75,
        updatedAt: now.subtract(const Duration(minutes: 3)),
      ),
      CampusZone(
        name: 'CS Commons & Glass Pods',
        buildingCode: 'ENG-4',
        category: 'study',
        crowdLevel: 71,
        noiseLevel: 'Focused',
        seatsAvailable: 11,
        powerOutlets: true,
        activeCheckIns: 36,
        vibeSummary: 'Whiteboard sprints in full swing, 2 pods still open',
        latitudeOffset: 0.78,
        longitudeOffset: 0.68,
        updatedAt: now.subtract(const Duration(minutes: 1)),
      ),
      CampusZone(
        name: 'Skyline Rooftop Terrace',
        buildingCode: 'ROOF',
        category: 'outdoor',
        crowdLevel: 24,
        noiseLevel: 'Silent',
        seatsAvailable: 22,
        powerOutlets: false,
        activeCheckIns: 12,
        vibeSummary: 'Hidden gem — crisp breeze & panoramic view for reading',
        latitudeOffset: 0.20,
        longitudeOffset: 0.70,
        updatedAt: now.subtract(const Duration(minutes: 9)),
      ),
    ]);

    await CampusSignal.db.insert(session, [
      CampusSignal(
        zoneId: zones[1].id!,
        zoneName: zones[1].name,
        title: 'Leftover Hackathon Pizza & Cold Brew',
        description:
            '4 full boxes still warm by the Union stage counter — grab a slice before 11 PM!',
        category: SignalCategory.freePerks,
        authorName: 'Maya R.',
        boostCount: 24,
        rsvpCount: 15,
        spotsLeft: 8,
        expiresAt: now.add(const Duration(minutes: 75)),
        createdAt: now.subtract(const Duration(minutes: 8)),
        isActive: true,
      ),
      CampusSignal(
        zoneId: zones[4].id!,
        zoneName: zones[4].name,
        title: 'Distributed Systems Whiteboard Sprint',
        description:
            'Prepping Raft & consensus diagrams on Pod 4B. Join if you want practice problems.',
        category: SignalCategory.studySquad,
        authorName: 'Arjun K.',
        boostCount: 18,
        rsvpCount: 5,
        spotsLeft: 3,
        expiresAt: now.add(const Duration(hours: 2)),
        createdAt: now.subtract(const Duration(minutes: 14)),
        isActive: true,
      ),
      CampusSignal(
        zoneId: zones[0].id!,
        zoneName: zones[0].name,
        title: '6 Window Desks w/ USB-C Hubs Just Opened',
        description:
            'Whole quiet row on Level 3 North cleared out after evening seminar.',
        category: SignalCategory.spotAlert,
        authorName: 'Elena T.',
        boostCount: 14,
        rsvpCount: 4,
        spotsLeft: 6,
        expiresAt: now.add(const Duration(minutes: 50)),
        createdAt: now.subtract(const Duration(minutes: 5)),
        isActive: true,
      ),
      CampusSignal(
        zoneId: zones[2].id!,
        zoneName: zones[2].name,
        title: 'Need 1 Flutter / Dart Dev for Demo Polish',
        description:
            'At Bench 2 in ProtoLab — trading espresso & snacks for quick animation help!',
        category: SignalCategory.helpNeeded,
        authorName: 'Devon S.',
        boostCount: 11,
        rsvpCount: 2,
        spotsLeft: 1,
        expiresAt: now.add(const Duration(minutes: 90)),
        createdAt: now.subtract(const Duration(minutes: 11)),
        isActive: true,
      ),
      CampusSignal(
        zoneId: zones[3].id!,
        zoneName: zones[3].name,
        title: 'Unplugged Lo-Fi Sunset Jam on the Quad',
        description:
            'Bringing two acoustic guitars & cajon near the brick amphitheater steps.',
        category: SignalCategory.jamSession,
        authorName: 'Sora L.',
        boostCount: 16,
        rsvpCount: 9,
        spotsLeft: null,
        expiresAt: now.add(const Duration(hours: 2)),
        createdAt: now.subtract(const Duration(minutes: 19)),
        isActive: true,
      ),
    ]);

    await ZoneCheckIn.db.insert(session, [
      ZoneCheckIn(
        zoneId: zones[4].id!,
        userName: 'Arjun K.',
        crowdEstimate: 72,
        noiseLevel: 'Focused',
        note: 'Pod 4B whiteboard open, AC is chilly bring a hoodie.',
        createdAt: now.subtract(const Duration(minutes: 2)),
      ),
      ZoneCheckIn(
        zoneId: zones[1].id!,
        userName: 'Maya R.',
        crowdEstimate: 85,
        noiseLevel: 'Buzzing',
        note: 'Espresso machine back up & pizza dropped at counter.',
        createdAt: now.subtract(const Duration(minutes: 5)),
      ),
      ZoneCheckIn(
        zoneId: zones[0].id!,
        userName: 'Elena T.',
        crowdEstimate: 35,
        noiseLevel: 'Silent',
        note: 'Super calm tonight, plenty of window outlets.',
        createdAt: now.subtract(const Duration(minutes: 9)),
      ),
    ]);
  }
}
