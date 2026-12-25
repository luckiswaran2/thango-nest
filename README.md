# thango nest

> **"Here, Together. One Room. One Experience."**

A real-time collaborative mobile & web experience built with **Flutter**, **Riverpod 3**, **Serverpod 4.2.0**, and **PostgreSQL**. Instead of everyone staring at separate feeds during a meetup, party, workshop, classroom, or college fest, **thango nest** turns every phone in the room into one synchronized shared instrument.

## Project Structure

Three-package Dart workspace:

- `thango_nest_server/` — Serverpod 4.2.0 backend, `.spy.yaml` models, PostgreSQL migrations, server-authoritative endpoints, real-time `Stream<T>` channels via `session.messages`, and integration tests.
- `thango_nest_client/` — Auto-generated type-safe Serverpod RPC & streaming client.
- `thango_nest_flutter/` — Responsive Flutter mobile & web app with Riverpod 3 state management and warm Material 3 theming.

## Features Implemented

1. **Rooms, Join Code, QR & Lobby** — Host creates a room with a unique 6-character code and QR code (`thangonest://room/CODE`). Players join via code or camera scan; spectators join read-only. Real-time participant grid, late-join snapshots, host controls (start/end/remove/launch).
2. **Pass-the-Spark** — Glowing animated spark passed across screen edges (`left`/`right`/`top`/`bottom`) with receiver portal animation, haptic feedback, atomic server-locked ownership transfers, and transfer history.
3. **Collaborative Blind-Canvas** — Players draw only inside their assigned section using normalized stroke events (never full image uploads). Other players' strokes stay hidden until the host triggers the simultaneous reveal.
4. **Concert Mode** — Full-screen flash-free synchronized light waves (`wave`, `pulse`, `aurora`, `rings`, `sunset`) synchronized via server clock offset (`serverNow`), scheduled room waves, pause/resume, mute, and reduced-motion accessibility toggles.
5. **Live Tug-of-War** — Two teams pull one physics-style rope (`-1.0` to `+1.0`) with server-authoritative momentum, friction, per-player rate limiting, leaderboard, reset, and winner detection.
6. **CrowdQuest (One-Secret-Per-Phone)** — Each participant privately receives their assigned clue (tap-to-peek privacy shield). Unrevealed clues and `answerHash`/`answerReveal` (`scope=serverOnly`) are never sent in general room snapshots.

## Security Highlights

- Cryptographically random room session tokens generated on the server and stored only as SHA-256 hashes (`sessionTokenHash`, `scope=serverOnly`).
- Every endpoint and real-time stream verifies caller token, room membership, active/removed state, room status, and role (`host` / `player` / `spectator`).
- `config/passwords.yaml` and `.serverpod/` are gitignored and never committed.

## Running Locally

Open this project folder in **Serverpod App Studio** (or start the Serverpod 4.2.0 runner in `thango_nest_server`). Migrations are automatically applied on startup.

```bash
# Analyze server
cd thango_nest_server && dart analyze

# Analyze & test Flutter app
cd thango_nest_flutter && dart analyze && flutter test
```

> **Note:** On Windows, if embedded PostgreSQL (`initdb`) fails under a OneDrive-synced folder, pause/exclude `.serverpod/` from OneDrive sync or run PostgreSQL via Docker Compose (after replacing any local dev passwords in `docker-compose.yaml` with environment variables).

## Serverpod Cloud Deployment

When ready to deploy:

```bash
serverpod cloud auth login
serverpod cloud launch
serverpod cloud deploy
```
