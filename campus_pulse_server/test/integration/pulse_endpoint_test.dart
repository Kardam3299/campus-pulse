import 'package:campus_pulse_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Pulse endpoint', (sessionBuilder, endpoints) {
    test(
      'when calling getSnapshot on fresh db then seeds zones, signals, and telemetry',
      () async {
        final snapshot = await endpoints.pulse.getSnapshot(
          sessionBuilder,
          guestKey: 'test-guest-1',
        );

        expect(snapshot.zones, hasLength(6));
        expect(snapshot.signals, hasLength(5));
        expect(snapshot.recentCheckIns, hasLength(3));
        expect(snapshot.campusEnergyScore, greaterThan(0));
        expect(snapshot.totalActiveStudents, greaterThan(0));
      },
    );

    test(
      'when checking in to a zone then updates zone and emits PulseEvent on stream',
      () async {
        final initial = await endpoints.pulse.getSnapshot(sessionBuilder);
        final zone = initial.zones.first;

        final stream = endpoints.pulse.watchPulse(sessionBuilder);
        await flushEventQueue();

        final updated = await endpoints.pulse.checkIn(
          sessionBuilder,
          zoneId: zone.id!,
          crowdEstimate: 90,
          noiseLevel: 'Loud',
          note: 'Standing room only!',
          displayName: 'Alex P.',
        );

        expect(updated.activeCheckIns, zone.activeCheckIns + 1);
        expect(updated.noiseLevel, 'Loud');

        final event = await stream.first;
        expect(event.eventType, 'zone_updated');
        expect(event.zone?.id, zone.id);
        expect(event.checkIn?.note, 'Standing room only!');
      },
    );

    test(
      'when creating a signal with invalid title then throws PulseException',
      () async {
        final initial = await endpoints.pulse.getSnapshot(sessionBuilder);
        final zone = initial.zones.first;

        await expectLater(
          endpoints.pulse.createSignal(
            sessionBuilder,
            zoneId: zone.id!,
            title: 'Hi',
            description: 'Valid description here',
            category: SignalCategory.studySquad,
            durationMinutes: 90,
          ),
          throwsA(isA<PulseException>()),
        );
      },
    );

    test(
      'when toggling boost and rsvp then counts increment and decrement cleanly',
      () async {
        final initial = await endpoints.pulse.getSnapshot(
          sessionBuilder,
          guestKey: 'actor-a',
        );
        final target = initial.signals.firstWhere((s) => s.spotsLeft != null);
        final initialBoost = target.boostCount;
        final initialRsvp = target.rsvpCount;
        final initialSpots = target.spotsLeft!;

        final boosted = await endpoints.pulse.toggleBoost(
          sessionBuilder,
          signalId: target.id!,
          guestKey: 'actor-a',
        );
        expect(boosted.boostCount, initialBoost + 1);

        final unboosted = await endpoints.pulse.toggleBoost(
          sessionBuilder,
          signalId: target.id!,
          guestKey: 'actor-a',
        );
        expect(unboosted.boostCount, initialBoost);

        final rsvped = await endpoints.pulse.toggleRsvp(
          sessionBuilder,
          signalId: target.id!,
          guestKey: 'actor-a',
        );
        expect(rsvped.rsvpCount, initialRsvp + 1);
        expect(rsvped.spotsLeft, initialSpots - 1);
      },
    );

    test(
      'when authenticated creator creates signal then other user cannot resolve it',
      () async {
        final creator = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '550e8400-e29b-41d4-a716-446655440001',
            {Scope('user')},
          ),
        );
        final otherUser = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '550e8400-e29b-41d4-a716-446655440002',
            {Scope('user')},
          ),
        );

        final initial = await endpoints.pulse.getSnapshot(creator);
        final created = await endpoints.pulse.createSignal(
          creator,
          zoneId: initial.zones.first.id!,
          title: 'Algorithms Review Pod',
          description: 'Dynamic programming practice on floor 3.',
          category: SignalCategory.studySquad,
          spotsLeft: 4,
          durationMinutes: 90,
        );

        await expectLater(
          endpoints.pulse.resolveSignal(otherUser, signalId: created.id!),
          throwsA(isA<PulseException>()),
        );

        await endpoints.pulse.resolveSignal(creator, signalId: created.id!);

        final after = await endpoints.pulse.getSnapshot(creator);
        expect(after.signals.any((s) => s.id == created.id), isFalse);
      },
    );
  });
}
