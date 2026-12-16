import 'package:campus_pulse/theme/pulse_theme.dart';
import 'package:campus_pulse/widgets/campus_radar_map.dart';
import 'package:campus_pulse/widgets/signal_card.dart';
import 'package:campus_pulse_client/campus_pulse_client.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CampusRadarMap displays zones and triggers callbacks', (
    tester,
  ) async {
    CampusZone? selected;
    CampusZone? checkedIn;

    final zones = [
      CampusZone(
        id: 1,
        name: 'North Library Quiet Wing',
        buildingCode: 'LIB-3',
        category: 'study',
        crowdLevel: 38,
        noiseLevel: 'Silent',
        seatsAvailable: 34,
        powerOutlets: true,
        activeCheckIns: 19,
        vibeSummary: 'Deep focus pods open',
        latitudeOffset: 0.3,
        longitudeOffset: 0.3,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        theme: PulseTheme.buildDarkTheme(),
        home: Scaffold(
          body: CampusRadarMap(
            zones: zones,
            selectedZoneId: 1,
            onSelectZone: (z) => selected = z,
            onCheckInZone: (z) => checkedIn = z,
          ),
        ),
      ),
    );

    expect(find.text('LIVE CAMPUS RADAR'), findsOneWidget);
    expect(find.text('LIB-3'), findsWidgets);
    expect(find.text('North Library Quiet Wing'), findsOneWidget);

    await tester.tap(find.text('LIB-3').first);
    expect(selected?.id, 1);

    await tester.tap(find.text('Check In'));
    expect(checkedIn?.id, 1);
  });

  testWidgets('SignalCard triggers Boost and Join actions', (tester) async {
    var boosted = false;
    var rsvped = false;

    final signal = CampusSignal(
      id: 10,
      zoneId: 1,
      zoneName: 'Student Union',
      title: 'Hackathon Pizza Drop',
      description: 'Four boxes left by the main stage.',
      category: SignalCategory.freePerks,
      authorName: 'Maya R.',
      boostCount: 12,
      rsvpCount: 5,
      spotsLeft: 3,
      expiresAt: DateTime.now().toUtc().add(const Duration(hours: 1)),
      isActive: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: PulseTheme.buildDarkTheme(),
        home: Scaffold(
          body: SignalCard(
            signal: signal,
            isBoosted: false,
            isRsvped: false,
            canResolve: false,
            onToggleBoost: () => boosted = true,
            onToggleRsvp: () => rsvped = true,
          ),
        ),
      ),
    );

    expect(find.text('Hackathon Pizza Drop'), findsOneWidget);
    expect(find.text('3 spots'), findsOneWidget);

    await tester.tap(find.text('12'));
    expect(boosted, isTrue);

    await tester.tap(find.text('Join (5)'));
    expect(rsvped, isTrue);
  });
}
