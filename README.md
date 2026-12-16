# Campus Pulse

**Campus Pulse** is a real-time campus crowd radar and flash-signal platform built with **Flutter** and **Serverpod 4.2**.

Instead of static event calendars, Campus Pulse gives students a live spatial pulse of campus:
- **Live Campus Radar**: Interactive animated sonar map tracking real-time occupancy, acoustic vibe (`Silent`, `Focused`, `Buzzing`, `Loud`), open seats, and outlet availability across campus zones.
- **1-Tap Crowd Check-Ins**: Smoothly blends crowd estimates in PostgreSQL transactions and broadcasts updates instantaneously over **Serverpod Streams** (`session.messages`).
- **Flash Signals**: Time-boxed student drops (`Study Squad`, `Free Perks`, `Spot Alert`, `Jam / Hangout`, `Quick SOS`) with live **Boost** upvotes, **Join / RSVP** spot tracking, and creator resolution.
- **Built-in Serverpod Authentication**: Multi-user email authentication (`serverpod_auth_idp`) with guest exploration mode and seamless live WebSocket sync.

## Project Structure

- `campus_pulse_server/` — Serverpod backend (`PulseEndpoint`, `.spy.yaml` models, migrations, integration tests)
- `campus_pulse_client/` — Auto-generated type-safe Dart/Flutter client
- `campus_pulse_flutter/` — Flutter app with nocturnal telemetry UI

## Run Locally

### Option A: Serverpod Runner (Recommended)
```powershell
cd campus_pulse_server
serverpod start
```

### Option B: Manual Server + Flutter
```powershell
cd campus_pulse_server
dart bin/main.dart --apply-migrations
```
In another terminal:
```powershell
cd campus_pulse_flutter
flutter run
```

## Run Server Integration Tests
No Docker setup is required for tests (embedded PostgreSQL is configured in `config/test.yaml`):
```powershell
cd campus_pulse_server
dart test
```

## Deploy to Serverpod Cloud
1. Sign up and create a project at http://serverpod.dev/to/hackfusion-console
2. Build the Flutter web bundle into the server's `web/app/` directory (or point `SERVER_URL` to your deployed API URL):
   ```powershell
   cd campus_pulse_flutter
   flutter build web --no-tree-shake-icons --base-href /
   xcopy /E /I /Y build\web ..\campus_pulse_server\web\app
   ```
3. Deploy from `campus_pulse_server`:
   ```powershell
   cd ..\campus_pulse_server
   serverpod cloud deploy
   ```
