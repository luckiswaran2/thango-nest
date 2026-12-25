import 'package:serverpod/serverpod.dart';

import '../core/room_auth.dart';
import '../generated/protocol.dart';

/// Server-authoritative Live Tug-of-War endpoint with rate-limited physics.
class TugEndpoint extends Endpoint {
  static const int _minPullIntervalMs = 80;
  static const double _pullImpulse = 0.045;
  static const double _frictionPerSec = 1.6;
  static const double _maxVelocity = 0.7;

  Future<TugSnapshot> _buildSnapshot(
    Session session,
    int roomId, {
    Transaction? transaction,
  }) async {
    final tug = await TugSession.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      transaction: transaction,
    );
    if (tug == null) {
      throw ThangoException(
        code: 'no_tug_session',
        message: 'No Tug-of-War session in this room.',
      );
    }
    final members = await TugTeamMember.db.find(
      session,
      where: (t) => t.sessionId.equals(tug.id!),
      orderBy: (t) => t.totalPulls.desc(),
      transaction: transaction,
    );
    return TugSnapshot(
      session: tug,
      members: members,
      version: tug.version,
    );
  }

  /// Starts a new Tug-of-War match (host only).
  Future<TugSnapshot> startTugSession(
    Session session, {
    required int roomId,
    required String sessionToken,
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
      final room = await RoomAuth.requireRoom(
        session,
        roomId,
        rejectEnded: true,
        transaction: tx,
      );

      final old = await TugSession.db.find(
        session,
        where: (t) =>
            t.roomId.equals(roomId) & t.status.notEquals(ActivityStatus.ended),
        transaction: tx,
      );
      for (final s in old) {
        await TugSession.db.updateRow(
          session,
          s.copyWith(
            status: ActivityStatus.ended,
            endedAt: now,
            version: s.version + 1,
          ),
          transaction: tx,
        );
      }

      await TugSession.db.insertRow(
        session,
        TugSession(
          roomId: roomId,
          status: ActivityStatus.active,
          teamAScore: 0.0,
          teamBScore: 0.0,
          ropePosition: 0.0,
          ropeVelocity: 0.0,
          version: 1,
          startedAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await RoomAuth.bumpRoomVersion(
        session,
        room,
        status: RoomStatus.live,
        currentActivity: ActivityType.tugOfWar,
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
      RoomAuth.tugChannel(roomId),
      TugEvent(
        eventType: 'tugStarted',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: now,
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  Future<TugSnapshot> getTugSnapshot(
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

  /// Joins Team A (left) or Team B (right).
  Future<TugSnapshot> joinTugTeam(
    Session session, {
    required int roomId,
    required String sessionToken,
    required String team,
  }) async {
    final safeTeam = team.toUpperCase() == 'B' ? 'B' : 'A';
    final now = DateTime.now().toUtc();

    final snapshot = await session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        allowSpectator: false,
        transaction: tx,
      );
      final tug = await TugSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (tug == null || tug.status == ActivityStatus.ended) {
        throw ThangoException(
          code: 'tug_not_active',
          message: 'No active Tug-of-War session.',
        );
      }

      final existing = await TugTeamMember.db.findFirstRow(
        session,
        where: (t) =>
            t.sessionId.equals(tug.id!) & t.participantId.equals(caller.id!),
        transaction: tx,
      );
      if (existing == null) {
        await TugTeamMember.db.insertRow(
          session,
          TugTeamMember(
            sessionId: tug.id!,
            participantId: caller.id!,
            team: safeTeam,
            totalPulls: 0,
          ),
          transaction: tx,
        );
      } else if (existing.team != safeTeam) {
        await TugTeamMember.db.updateRow(
          session,
          existing.copyWith(team: safeTeam),
          transaction: tx,
        );
      }

      await TugSession.db.updateRow(
        session,
        tug.copyWith(version: tug.version + 1, updatedAt: now),
        transaction: tx,
      );
      return _buildSnapshot(session, roomId, transaction: tx);
    });

    await session.messages.postMessage(
      RoomAuth.tugChannel(roomId),
      TugEvent(
        eventType: 'teamJoined',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: now,
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Processes one rate-limited pull input and updates rope physics on the server.
  Future<TugSnapshot> submitTugInput(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final now = DateTime.now().toUtc();
    var declaredWinner = false;

    final snapshot = await session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        allowSpectator: false,
        transaction: tx,
      );
      final tug = await TugSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (tug == null || tug.status != ActivityStatus.active) {
        throw ThangoException(
          code: 'tug_not_active',
          message: 'Tug-of-War is not currently active.',
        );
      }
      if (tug.winningTeam != null) {
        return _buildSnapshot(session, roomId, transaction: tx);
      }

      final member = await TugTeamMember.db.findFirstRow(
        session,
        where: (t) =>
            t.sessionId.equals(tug.id!) & t.participantId.equals(caller.id!),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (member == null) {
        throw ThangoException(
          code: 'no_team',
          message: 'Pick Team A or Team B before pulling!',
        );
      }

      if (member.lastInputAt != null &&
          now.difference(member.lastInputAt!).inMilliseconds <
              _minPullIntervalMs) {
        return _buildSnapshot(session, roomId, transaction: tx);
      }

      final dt = (now.difference(tug.updatedAt).inMilliseconds / 1000.0).clamp(
        0.01,
        0.4,
      );
      final decay = (1.0 - _frictionPerSec * dt).clamp(0.0, 1.0);
      final direction = member.team == 'A' ? -1.0 : 1.0;

      final nextVelocity = (tug.ropeVelocity * decay + direction * _pullImpulse)
          .clamp(-_maxVelocity, _maxVelocity);
      final nextPosition =
          (tug.ropePosition +
                  direction * _pullImpulse +
                  nextVelocity * dt * 0.45)
              .clamp(-1.0, 1.0);

      String? winner;
      if (nextPosition <= -1.0) {
        winner = 'A';
        declaredWinner = true;
      } else if (nextPosition >= 1.0) {
        winner = 'B';
        declaredWinner = true;
      }

      await TugInput.db.insertRow(
        session,
        TugInput(
          sessionId: tug.id!,
          participantId: caller.id!,
          team: member.team,
          inputStrength: 1.0,
          createdAt: now,
        ),
        transaction: tx,
      );

      await TugTeamMember.db.updateRow(
        session,
        member.copyWith(
          totalPulls: member.totalPulls + 1,
          lastInputAt: now,
        ),
        transaction: tx,
      );

      await TugSession.db.updateRow(
        session,
        tug.copyWith(
          teamAScore: tug.teamAScore + (member.team == 'A' ? 1.0 : 0.0),
          teamBScore: tug.teamBScore + (member.team == 'B' ? 1.0 : 0.0),
          ropePosition: nextPosition,
          ropeVelocity: winner != null ? 0.0 : nextVelocity,
          winningTeam: winner,
          status: winner != null ? ActivityStatus.revealed : tug.status,
          version: tug.version + 1,
          updatedAt: now,
        ),
        transaction: tx,
      );

      return _buildSnapshot(session, roomId, transaction: tx);
    });

    await session.messages.postMessage(
      RoomAuth.tugChannel(roomId),
      TugEvent(
        eventType: declaredWinner ? 'tugWinnerDeclared' : 'ropePositionChanged',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: now,
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  Future<List<TugTeamMember>> getTugLeaderboard(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    final snap = await _buildSnapshot(session, roomId);
    return snap.members;
  }

  Future<TugSnapshot> _setStatus(
    Session session, {
    required int roomId,
    required String sessionToken,
    required ActivityStatus status,
    required String eventType,
    bool resetScores = false,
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
      final tug = await TugSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (tug == null) {
        throw ThangoException(
          code: 'no_tug_session',
          message: 'No Tug-of-War session found.',
        );
      }

      if (resetScores) {
        final members = await TugTeamMember.db.find(
          session,
          where: (t) => t.sessionId.equals(tug.id!),
          transaction: tx,
        );
        for (final m in members) {
          await TugTeamMember.db.updateRow(
            session,
            m.copyWith(totalPulls: 0, lastInputAt: null),
            transaction: tx,
          );
        }
      }

      await TugSession.db.updateRow(
        session,
        tug.copyWith(
          status: status,
          teamAScore: resetScores ? 0.0 : tug.teamAScore,
          teamBScore: resetScores ? 0.0 : tug.teamBScore,
          ropePosition: resetScores ? 0.0 : tug.ropePosition,
          ropeVelocity: resetScores ? 0.0 : tug.ropeVelocity,
          winningTeam: resetScores ? null : tug.winningTeam,
          endedAt: status == ActivityStatus.ended ? now : tug.endedAt,
          updatedAt: now,
          version: tug.version + 1,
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
      RoomAuth.tugChannel(roomId),
      TugEvent(
        eventType: eventType,
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: now,
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  Future<TugSnapshot> pauseTugSession(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) => _setStatus(
    session,
    roomId: roomId,
    sessionToken: sessionToken,
    status: ActivityStatus.paused,
    eventType: 'tugPaused',
  );

  Future<TugSnapshot> resumeTugSession(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) => _setStatus(
    session,
    roomId: roomId,
    sessionToken: sessionToken,
    status: ActivityStatus.active,
    eventType: 'tugResumed',
  );

  Future<TugSnapshot> resetTugSession(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) => _setStatus(
    session,
    roomId: roomId,
    sessionToken: sessionToken,
    status: ActivityStatus.active,
    eventType: 'tugStarted',
    resetScores: true,
  );

  Future<TugSnapshot> endTugSession(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final snap = await _setStatus(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
      status: ActivityStatus.ended,
      eventType: 'tugSessionEnded',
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

  /// Real-time Tug-of-War stream emitting current state then live updates.
  Stream<TugEvent> watchTug(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async* {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    final stream = session.messages.createStream<TugEvent>(
      RoomAuth.tugChannel(roomId),
    );
    final snap = await _buildSnapshot(session, roomId);
    yield TugEvent(
      eventType: 'snapshot',
      sessionId: snap.session.id!,
      version: snap.version,
      timestamp: DateTime.now().toUtc(),
      snapshot: snap,
    );
    await for (final event in stream) {
      yield event;
    }
  }
}
