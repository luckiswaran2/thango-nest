import 'dart:convert';
import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../core/room_auth.dart';
import '../generated/protocol.dart';

/// Collaborative Blind-Canvas endpoint with server-validated region bounds.
class CanvasEndpoint extends Endpoint {
  Future<CanvasSnapshot> _buildSnapshot(
    Session session,
    int roomId, {
    required Participant viewer,
    Transaction? transaction,
  }) async {
    final canvas = await CanvasSession.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      transaction: transaction,
    );
    if (canvas == null) {
      throw ThangoException(
        code: 'no_canvas_session',
        message: 'No Blind-Canvas session in this room.',
      );
    }

    final assignments = await CanvasAssignment.db.find(
      session,
      where: (t) => t.sessionId.equals(canvas.id!),
      orderBy: (t) => t.sectionIndex,
      transaction: transaction,
    );

    final canSeeAll =
        canvas.revealEnabled || viewer.role == ParticipantRole.host;
    final strokes = canSeeAll
        ? await CanvasStroke.db.find(
            session,
            where: (t) => t.sessionId.equals(canvas.id!),
            orderBy: (t) => t.createdAt,
            transaction: transaction,
          )
        : await CanvasStroke.db.find(
            session,
            where: (t) =>
                t.sessionId.equals(canvas.id!) &
                t.participantId.equals(viewer.id!),
            orderBy: (t) => t.createdAt,
            transaction: transaction,
          );

    return CanvasSnapshot(
      session: canvas,
      assignments: assignments,
      strokes: strokes,
      version: canvas.version,
    );
  }

  Future<CanvasAssignment> _ensureAssignment(
    Session session, {
    required CanvasSession canvas,
    required Participant participant,
    Transaction? transaction,
  }) async {
    final existing = await CanvasAssignment.db.findFirstRow(
      session,
      where: (t) =>
          t.sessionId.equals(canvas.id!) &
          t.participantId.equals(participant.id!),
      transaction: transaction,
    );
    if (existing != null) return existing;

    final all = await CanvasAssignment.db.find(
      session,
      where: (t) => t.sessionId.equals(canvas.id!),
      transaction: transaction,
    );
    final totalCells = canvas.gridCols * canvas.gridRows;
    final index = all.length % totalCells;
    final col = index % canvas.gridCols;
    final row = index ~/ canvas.gridCols;
    final cellW = canvas.canvasWidth / canvas.gridCols;
    final cellH = canvas.canvasHeight / canvas.gridRows;

    return CanvasAssignment.db.insertRow(
      session,
      CanvasAssignment(
        sessionId: canvas.id!,
        participantId: participant.id!,
        sectionIndex: index,
        sectionX: col * cellW,
        sectionY: row * cellH,
        sectionWidth: cellW,
        sectionHeight: cellH,
        isCompleted: false,
      ),
      transaction: transaction,
    );
  }

  /// Starts a Blind-Canvas session and assigns sections to active players (host only).
  Future<CanvasSnapshot> startCanvasSession(
    Session session, {
    required int roomId,
    required String sessionToken,
    String promptTitle = 'Together Masterpiece',
  }) async {
    final (host, snapshot) = await session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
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

      final oldSessions = await CanvasSession.db.find(
        session,
        where: (t) =>
            t.roomId.equals(roomId) & t.status.notEquals(ActivityStatus.ended),
        transaction: tx,
      );
      for (final old in oldSessions) {
        await CanvasSession.db.updateRow(
          session,
          old.copyWith(
            status: ActivityStatus.ended,
            endedAt: DateTime.now().toUtc(),
            version: old.version + 1,
          ),
          transaction: tx,
        );
      }

      final members = await Participant.db.find(
        session,
        where: (t) =>
            t.roomId.equals(roomId) &
            t.isRemoved.equals(false) &
            t.role.notEquals(ParticipantRole.spectator),
        orderBy: (t) => t.joinedAt,
        transaction: tx,
      );

      final count = math.max(2, members.length);
      final cols = count <= 2 ? 2 : math.sqrt(count).ceil();
      final rows = (count / cols).ceil();
      final safePrompt = promptTitle.trim().isEmpty
          ? 'Together Masterpiece'
          : promptTitle.trim().substring(
              0,
              math.min(50, promptTitle.trim().length),
            );

      final canvas = await CanvasSession.db.insertRow(
        session,
        CanvasSession(
          roomId: roomId,
          status: ActivityStatus.active,
          promptTitle: safePrompt,
          canvasWidth: 1000.0,
          canvasHeight: 1000.0,
          gridCols: cols,
          gridRows: rows,
          revealEnabled: false,
          version: 1,
          startedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      for (final member in members) {
        await _ensureAssignment(
          session,
          canvas: canvas,
          participant: member,
          transaction: tx,
        );
      }

      await RoomAuth.bumpRoomVersion(
        session,
        room,
        status: RoomStatus.live,
        currentActivity: ActivityType.togetherDraw,
        startedAt: room.startedAt ?? DateTime.now().toUtc(),
        transaction: tx,
      );

      final snap = await _buildSnapshot(
        session,
        roomId,
        viewer: caller,
        transaction: tx,
      );
      return (caller, snap);
    });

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
    await session.messages.postMessage(
      RoomAuth.canvasChannel(roomId),
      CanvasEvent(
        eventType: 'canvasStarted',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Gets the latest snapshot (hides other players' strokes until reveal).
  Future<CanvasSnapshot> getCanvasSnapshot(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final viewer = await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    return _buildSnapshot(session, roomId, viewer: viewer);
  }

  /// Returns or lazily assigns the caller's canvas section (for late joiners).
  Future<CanvasAssignment> getCanvasAssignment(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    return session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        allowSpectator: false,
        transaction: tx,
      );
      final canvas = await CanvasSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (canvas == null) {
        throw ThangoException(
          code: 'no_canvas_session',
          message: 'No active canvas session.',
        );
      }
      return _ensureAssignment(
        session,
        canvas: canvas,
        participant: caller,
        transaction: tx,
      );
    });
  }

  /// Submits a stroke normalized to `[0, 1]` coordinates within the caller's section.
  Future<CanvasStroke> submitCanvasStroke(
    Session session, {
    required int roomId,
    required String sessionToken,
    required String pointsJson,
    required int strokeColor,
    required double strokeWidth,
  }) async {
    final decoded = jsonDecode(pointsJson);
    if (decoded is! List || decoded.isEmpty || decoded.length > 500) {
      throw ThangoException(
        code: 'invalid_stroke',
        message: 'Stroke must contain between 1 and 500 points.',
      );
    }

    final safePoints = <List<double>>[];
    for (final pt in decoded) {
      if (pt is! List || pt.length != 2) continue;
      final x = (pt[0] as num).toDouble().clamp(0.0, 1.0);
      final y = (pt[1] as num).toDouble().clamp(0.0, 1.0);
      safePoints.add([x, y]);
    }
    if (safePoints.isEmpty) {
      throw ThangoException(
        code: 'invalid_stroke',
        message: 'Stroke contains no valid coordinates.',
      );
    }

    final safeWidth = strokeWidth.clamp(1.0, 28.0);
    final (stroke, newVersion) = await session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        allowSpectator: false,
        transaction: tx,
      );
      final canvas = await CanvasSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (canvas == null || canvas.status != ActivityStatus.active) {
        throw ThangoException(
          code: 'canvas_not_active',
          message: 'Blind-Canvas is not currently accepting strokes.',
        );
      }

      final assignment = await _ensureAssignment(
        session,
        canvas: canvas,
        participant: caller,
        transaction: tx,
      );

      final inserted = await CanvasStroke.db.insertRow(
        session,
        CanvasStroke(
          sessionId: canvas.id!,
          participantId: caller.id!,
          sectionIndex: assignment.sectionIndex,
          pointsJson: jsonEncode(safePoints),
          strokeColor: strokeColor,
          strokeWidth: safeWidth,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      final updatedCanvas = await CanvasSession.db.updateRow(
        session,
        canvas.copyWith(version: canvas.version + 1),
        transaction: tx,
      );

      return (inserted, updatedCanvas.version);
    });

    await session.messages.postMessage(
      RoomAuth.canvasChannel(roomId),
      CanvasEvent(
        eventType: 'strokeAdded',
        sessionId: stroke.sessionId,
        version: newVersion,
        timestamp: DateTime.now().toUtc(),
        stroke: stroke,
      ),
    );
    return stroke;
  }

  /// Returns strokes permitted for the caller.
  Future<List<CanvasStroke>> getCanvasStrokes(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final viewer = await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    final snap = await _buildSnapshot(session, roomId, viewer: viewer);
    return snap.strokes;
  }

  /// Marks the caller's assigned section as completed.
  Future<CanvasAssignment> markSectionCompleted(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final (updated, version) = await session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        allowSpectator: false,
        transaction: tx,
      );
      final canvas = await CanvasSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (canvas == null) {
        throw ThangoException(
          code: 'no_canvas_session',
          message: 'No canvas session found.',
        );
      }
      final assignment = await _ensureAssignment(
        session,
        canvas: canvas,
        participant: caller,
        transaction: tx,
      );
      final saved = await CanvasAssignment.db.updateRow(
        session,
        assignment.copyWith(isCompleted: true),
        transaction: tx,
      );
      final updatedCanvas = await CanvasSession.db.updateRow(
        session,
        canvas.copyWith(version: canvas.version + 1),
        transaction: tx,
      );
      return (saved, updatedCanvas.version);
    });

    await session.messages.postMessage(
      RoomAuth.canvasChannel(roomId),
      CanvasEvent(
        eventType: 'sectionCompleted',
        sessionId: updated.sessionId,
        version: version,
        timestamp: DateTime.now().toUtc(),
        assignment: updated,
      ),
    );
    return updated;
  }

  /// Reveals the assembled artwork simultaneously to everyone (host only).
  Future<CanvasSnapshot> revealCanvas(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final snapshot = await session.db.transaction((tx) async {
      final host = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      final canvas = await CanvasSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (canvas == null) {
        throw ThangoException(
          code: 'no_canvas_session',
          message: 'No canvas session found.',
        );
      }
      await CanvasSession.db.updateRow(
        session,
        canvas.copyWith(
          revealEnabled: true,
          status: ActivityStatus.revealed,
          version: canvas.version + 1,
        ),
        transaction: tx,
      );
      return _buildSnapshot(
        session,
        roomId,
        viewer: host,
        transaction: tx,
      );
    });

    await session.messages.postMessage(
      RoomAuth.canvasChannel(roomId),
      CanvasEvent(
        eventType: 'canvasRevealed',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Ends the Blind-Canvas session (host only).
  Future<CanvasSnapshot> endCanvasSession(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final snapshot = await session.db.transaction((tx) async {
      final host = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      final canvas = await CanvasSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (canvas == null) {
        throw ThangoException(
          code: 'no_canvas_session',
          message: 'No canvas session found.',
        );
      }
      await CanvasSession.db.updateRow(
        session,
        canvas.copyWith(
          status: ActivityStatus.ended,
          endedAt: DateTime.now().toUtc(),
          version: canvas.version + 1,
        ),
        transaction: tx,
      );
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
      return _buildSnapshot(
        session,
        roomId,
        viewer: host,
        transaction: tx,
      );
    });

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
    await session.messages.postMessage(
      RoomAuth.canvasChannel(roomId),
      CanvasEvent(
        eventType: 'canvasSessionEnded',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Real-time Blind-Canvas stream (filters strokes for blind privacy until reveal).
  Stream<CanvasEvent> watchCanvas(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async* {
    final viewer = await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    final stream = session.messages.createStream<CanvasEvent>(
      RoomAuth.canvasChannel(roomId),
    );
    final snap = await _buildSnapshot(session, roomId, viewer: viewer);
    yield CanvasEvent(
      eventType: 'snapshot',
      sessionId: snap.session.id!,
      version: snap.version,
      timestamp: DateTime.now().toUtc(),
      snapshot: snap,
    );

    await for (final event in stream) {
      if (event.eventType == 'strokeAdded' &&
          event.stroke != null &&
          event.stroke!.participantId != viewer.id &&
          viewer.role != ParticipantRole.host) {
        final current = await CanvasSession.db.findById(
          session,
          event.sessionId,
        );
        if (current != null && !current.revealEnabled) {
          continue;
        }
      }
      yield event;
    }
  }
}
