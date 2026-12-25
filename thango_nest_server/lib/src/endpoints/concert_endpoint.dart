import 'package:serverpod/serverpod.dart';

import '../core/room_auth.dart';
import '../generated/protocol.dart';

/// Synchronized Concert Mode endpoint broadcasting timing and wave configs.
class ConcertEndpoint extends Endpoint {
  static const _allowedPatterns = {
    'wave',
    'pulse',
    'aurora',
    'rings',
    'sunset',
  };

  Future<ConcertSnapshot> _buildSnapshot(
    Session session,
    int roomId, {
    Transaction? transaction,
  }) async {
    final concert = await ConcertSession.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      transaction: transaction,
    );
    if (concert == null) {
      throw ThangoException(
        code: 'no_concert_session',
        message: 'No Concert Mode session in this room.',
      );
    }
    final events = await ConcertEvent.db.find(
      session,
      where: (t) => t.sessionId.equals(concert.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 12,
      transaction: transaction,
    );
    return ConcertSnapshot(
      session: concert,
      serverNow: DateTime.now().toUtc(),
      recentEvents: events,
      version: concert.version,
    );
  }

  /// Starts a synchronized Concert Mode session (host only).
  Future<ConcertSnapshot> startConcert(
    Session session, {
    required int roomId,
    required String sessionToken,
    String pattern = 'wave',
    int primaryColor = 0xFFFF6B4A,
    int secondaryColor = 0xFFFFB84D,
    double intensity = 0.85,
    int beatIntervalMs = 600,
  }) async {
    final safePattern = _allowedPatterns.contains(pattern) ? pattern : 'wave';
    final safeIntensity = intensity.clamp(0.1, 1.0);
    final safeBeat = beatIntervalMs.clamp(350, 2000);
    final now = DateTime.now().toUtc();

    final snapshot = await session.db.transaction((tx) async {
      await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      final room = await RoomAuth.requireRoom(
        session,
        roomId,
        rejectEnded: true,
        transaction: tx,
      );

      final old = await ConcertSession.db.find(
        session,
        where: (t) =>
            t.roomId.equals(roomId) & t.status.notEquals(ActivityStatus.ended),
        transaction: tx,
      );
      for (final s in old) {
        await ConcertSession.db.updateRow(
          session,
          s.copyWith(
            status: ActivityStatus.ended,
            endedAt: now,
            version: s.version + 1,
          ),
          transaction: tx,
        );
      }

      await ConcertSession.db.insertRow(
        session,
        ConcertSession(
          roomId: roomId,
          status: ActivityStatus.active,
          activePattern: safePattern,
          activeColor: primaryColor,
          secondaryColor: secondaryColor,
          intensity: safeIntensity,
          beatIntervalMs: safeBeat,
          startAt: now,
          currentSequence: 1,
          version: 1,
          createdAt: now,
        ),
        transaction: tx,
      );

      await RoomAuth.bumpRoomVersion(
        session,
        room,
        status: RoomStatus.live,
        currentActivity: ActivityType.concertMode,
        startedAt: room.startedAt ?? now,
        transaction: tx,
      );

      return _buildSnapshot(session, roomId, transaction: tx);
    });

    final roomSnap = await RoomAuth.buildRoomSnapshot(session, roomId);
    await session.messages.postMessage(
      RoomAuth.roomChannel(roomId),
      RoomEvent(
        eventType: 'activityChanged',
        roomId: roomId,
        version: roomSnap.version,
        timestamp: now,
        snapshot: roomSnap,
      ),
    );
    await session.messages.postMessage(
      RoomAuth.concertChannel(roomId),
      ConcertStreamEvent(
        eventType: 'concertStarted',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        serverNow: now,
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Gets the latest Concert Mode snapshot with server clock reference.
  Future<ConcertSnapshot> getConcertSnapshot(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    return _buildSnapshot(session, roomId);
  }

  Future<ConcertSnapshot> _updateConcert(
    Session session, {
    required int roomId,
    required String sessionToken,
    required String eventType,
    String? pattern,
    int? activeColor,
    int? secondaryColor,
    double? intensity,
    int? beatIntervalMs,
    ActivityStatus? status,
  }) async {
    final now = DateTime.now().toUtc();
    final snapshot = await session.db.transaction((tx) async {
      await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      final concert = await ConcertSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (concert == null) {
        throw ThangoException(
          code: 'no_concert_session',
          message: 'No Concert Mode session found.',
        );
      }

      await ConcertSession.db.updateRow(
        session,
        concert.copyWith(
          activePattern: pattern ?? concert.activePattern,
          activeColor: activeColor ?? concert.activeColor,
          secondaryColor: secondaryColor ?? concert.secondaryColor,
          intensity: intensity ?? concert.intensity,
          beatIntervalMs: beatIntervalMs ?? concert.beatIntervalMs,
          status: status ?? concert.status,
          currentSequence: concert.currentSequence + 1,
          version: concert.version + 1,
          endedAt: status == ActivityStatus.ended ? now : concert.endedAt,
        ),
        transaction: tx,
      );

      if (status == ActivityStatus.ended) {
        final room = await RoomAuth.requireRoom(
          session,
          roomId,
          transaction: tx,
        );
        await RoomAuth.bumpRoomVersion(
          session,
          room,
          currentActivity: ActivityType.none,
          transaction: tx,
        );
      }

      return _buildSnapshot(session, roomId, transaction: tx);
    });

    await session.messages.postMessage(
      RoomAuth.concertChannel(roomId),
      ConcertStreamEvent(
        eventType: eventType,
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        serverNow: now,
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Changes the room-wide light animation pattern (host only).
  Future<ConcertSnapshot> changeConcertPattern(
    Session session, {
    required int roomId,
    required String sessionToken,
    required String pattern,
  }) async {
    final safePattern = _allowedPatterns.contains(pattern) ? pattern : 'wave';
    return _updateConcert(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
      eventType: 'patternChanged',
      pattern: safePattern,
    );
  }

  /// Changes the primary and secondary palette colors (host only).
  Future<ConcertSnapshot> changeConcertColor(
    Session session, {
    required int roomId,
    required String sessionToken,
    required int primaryColor,
    required int secondaryColor,
  }) async {
    return _updateConcert(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
      eventType: 'colorChanged',
      activeColor: primaryColor,
      secondaryColor: secondaryColor,
    );
  }

  /// Updates intensity and smooth beat interval (host only).
  Future<ConcertSnapshot> setConcertIntensity(
    Session session, {
    required int roomId,
    required String sessionToken,
    required double intensity,
    int? beatIntervalMs,
  }) async {
    return _updateConcert(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
      eventType: 'intensityChanged',
      intensity: intensity.clamp(0.1, 1.0),
      beatIntervalMs: beatIntervalMs?.clamp(350, 2000),
    );
  }

  /// Schedules a synchronized wave burst across all devices (host only).
  Future<ConcertSnapshot> scheduleConcertWave(
    Session session, {
    required int roomId,
    required String sessionToken,
    int delayMs = 1500,
    String waveLabel = 'Room Wave',
  }) async {
    final now = DateTime.now().toUtc();
    final scheduledAt = now.add(
      Duration(milliseconds: delayMs.clamp(300, 5000)),
    );
    final (snapshot, event) = await session.db.transaction((tx) async {
      await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      final concert = await ConcertSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (concert == null) {
        throw ThangoException(
          code: 'no_concert_session',
          message: 'No concert session found.',
        );
      }
      final created = await ConcertEvent.db.insertRow(
        session,
        ConcertEvent(
          sessionId: concert.id!,
          eventType: 'wave',
          eventPayload: waveLabel,
          scheduledAt: scheduledAt,
          createdAt: now,
        ),
        transaction: tx,
      );
      await ConcertSession.db.updateRow(
        session,
        concert.copyWith(
          currentSequence: concert.currentSequence + 1,
          version: concert.version + 1,
        ),
        transaction: tx,
      );
      final snap = await _buildSnapshot(session, roomId, transaction: tx);
      return (snap, created);
    });

    await session.messages.postMessage(
      RoomAuth.concertChannel(roomId),
      ConcertStreamEvent(
        eventType: 'waveScheduled',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        serverNow: now,
        snapshot: snapshot,
        event: event,
      ),
    );
    return snapshot;
  }

  Future<ConcertSnapshot> pauseConcert(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) => _updateConcert(
    session,
    roomId: roomId,
    sessionToken: sessionToken,
    eventType: 'concertPaused',
    status: ActivityStatus.paused,
  );

  Future<ConcertSnapshot> resumeConcert(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) => _updateConcert(
    session,
    roomId: roomId,
    sessionToken: sessionToken,
    eventType: 'concertResumed',
    status: ActivityStatus.active,
  );

  Future<ConcertSnapshot> endConcert(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final snap = await _updateConcert(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
      eventType: 'concertEnded',
      status: ActivityStatus.ended,
    );
    final roomSnap = await RoomAuth.buildRoomSnapshot(session, roomId);
    await session.messages.postMessage(
      RoomAuth.roomChannel(roomId),
      RoomEvent(
        eventType: 'activityChanged',
        roomId: roomId,
        version: roomSnap.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: roomSnap,
      ),
    );
    return snap;
  }

  /// Real-time Concert Mode stream with server timestamp snapshot for clock sync.
  Stream<ConcertStreamEvent> watchConcert(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async* {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    final stream = session.messages.createStream<ConcertStreamEvent>(
      RoomAuth.concertChannel(roomId),
    );
    final snap = await _buildSnapshot(session, roomId);
    yield ConcertStreamEvent(
      eventType: 'snapshot',
      sessionId: snap.session.id!,
      version: snap.version,
      serverNow: DateTime.now().toUtc(),
      snapshot: snap,
    );
    await for (final event in stream) {
      yield event;
    }
  }
}
