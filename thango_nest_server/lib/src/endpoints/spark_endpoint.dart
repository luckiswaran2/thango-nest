import 'package:serverpod/serverpod.dart';

import '../core/room_auth.dart';
import '../generated/protocol.dart';

/// Server-authoritative Pass-the-Spark endpoint with atomic transfer locking.
class SparkEndpoint extends Endpoint {
  Future<SparkSnapshot> _buildSnapshot(
    Session session,
    int roomId, {
    Transaction? transaction,
  }) async {
    final spark = await SparkSession.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      transaction: transaction,
    );
    if (spark == null) {
      throw ThangoException(
        code: 'no_spark_session',
        message: 'No active Pass-the-Spark session in this room.',
      );
    }

    final history = await SparkTransfer.db.find(
      session,
      where: (t) => t.sessionId.equals(spark.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
      transaction: transaction,
    );

    SparkTransfer? pending;
    if (spark.pendingTransferId != null) {
      final found = await SparkTransfer.db.findById(
        session,
        spark.pendingTransferId!,
        transaction: transaction,
      );
      if (found != null && found.transferStatus == 'pending') {
        pending = found;
      }
    }

    return SparkSnapshot(
      session: spark,
      history: history,
      pendingTransfer: pending,
      version: spark.version,
    );
  }

  Future<void> _broadcastRoomActivity(
    Session session,
    int roomId,
    ActivityType activity,
  ) async {
    final snap = await RoomAuth.buildRoomSnapshot(session, roomId);
    await session.messages.postMessage(
      RoomAuth.roomChannel(roomId),
      RoomEvent(
        eventType: 'activityChanged',
        roomId: roomId,
        version: snap.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snap,
        message: 'Activity: ${activity.name}',
      ),
    );
  }

  /// Starts a new Pass-the-Spark session (host only).
  Future<SparkSnapshot> startSparkSession(
    Session session, {
    required int roomId,
    required String sessionToken,
    int? initialOwnerId,
  }) async {
    final snapshot = await session.db.transaction((tx) async {
      final host = await RoomAuth.requireMember(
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

      final existing = await SparkSession.db.find(
        session,
        where: (t) =>
            t.roomId.equals(roomId) & t.status.notEquals(ActivityStatus.ended),
        transaction: tx,
      );
      for (final old in existing) {
        await SparkSession.db.updateRow(
          session,
          old.copyWith(
            status: ActivityStatus.ended,
            endedAt: DateTime.now().toUtc(),
            version: old.version + 1,
          ),
          transaction: tx,
        );
      }

      var ownerId = host.id!;
      if (initialOwnerId != null) {
        final candidate = await Participant.db.findById(
          session,
          initialOwnerId,
          transaction: tx,
        );
        if (candidate != null &&
            candidate.roomId == roomId &&
            !candidate.isRemoved) {
          ownerId = candidate.id!;
        }
      }

      await SparkSession.db.insertRow(
        session,
        SparkSession(
          roomId: roomId,
          status: ActivityStatus.active,
          currentOwnerId: ownerId,
          transferCount: 0,
          version: 1,
          startedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      await RoomAuth.bumpRoomVersion(
        session,
        room,
        status: RoomStatus.live,
        currentActivity: ActivityType.passTheSpark,
        startedAt: room.startedAt ?? DateTime.now().toUtc(),
        transaction: tx,
      );

      return _buildSnapshot(session, roomId, transaction: tx);
    });

    await _broadcastRoomActivity(session, roomId, ActivityType.passTheSpark);
    await session.messages.postMessage(
      RoomAuth.sparkChannel(roomId),
      SparkEvent(
        eventType: 'sparkStarted',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Gets the latest Pass-the-Spark snapshot for late joiners.
  Future<SparkSnapshot> getSparkSnapshot(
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

  /// Requests transferring the spark to another active participant.
  Future<SparkSnapshot> requestSparkTransfer(
    Session session, {
    required int roomId,
    required String sessionToken,
    required int toParticipantId,
    String edgeDirection = 'right',
  }) async {
    final allowedDirections = {'left', 'right', 'top', 'bottom'};
    final safeDirection = allowedDirections.contains(edgeDirection)
        ? edgeDirection
        : 'right';

    final (snapshot, transfer) = await session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        allowSpectator: false,
        transaction: tx,
      );

      final spark = await SparkSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (spark == null || spark.status != ActivityStatus.active) {
        throw ThangoException(
          code: 'spark_not_active',
          message: 'Pass-the-Spark is not active.',
        );
      }
      if (spark.currentOwnerId != caller.id) {
        throw ThangoException(
          code: 'not_spark_owner',
          message: 'Only the current spark holder can pass it.',
        );
      }
      if (spark.pendingTransferId != null) {
        throw ThangoException(
          code: 'transfer_pending',
          message: 'A spark transfer is already waiting to be accepted.',
        );
      }
      if (toParticipantId == caller.id) {
        throw ThangoException(
          code: 'invalid_target',
          message: 'Choose a different participant to pass the spark to.',
        );
      }

      final target = await Participant.db.findById(
        session,
        toParticipantId,
        transaction: tx,
      );
      if (target == null ||
          target.roomId != roomId ||
          target.isRemoved ||
          target.role == ParticipantRole.spectator) {
        throw ThangoException(
          code: 'invalid_target',
          message: 'Target participant cannot receive the spark.',
        );
      }

      final created = await SparkTransfer.db.insertRow(
        session,
        SparkTransfer(
          sessionId: spark.id!,
          fromParticipantId: caller.id!,
          toParticipantId: toParticipantId,
          transferStatus: 'pending',
          edgeDirection: safeDirection,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      await SparkSession.db.updateRow(
        session,
        spark.copyWith(
          pendingTransferId: created.id,
          version: spark.version + 1,
        ),
        transaction: tx,
      );

      final snap = await _buildSnapshot(session, roomId, transaction: tx);
      return (snap, created);
    });

    await session.messages.postMessage(
      RoomAuth.sparkChannel(roomId),
      SparkEvent(
        eventType: 'sparkTransferRequested',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
        transfer: transfer,
      ),
    );
    return snapshot;
  }

  /// Accepts a pending spark transfer targeted at the caller.
  Future<SparkSnapshot> acceptSparkTransfer(
    Session session, {
    required int roomId,
    required String sessionToken,
    required int transferId,
  }) async {
    final (snapshot, transfer) = await session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        allowSpectator: false,
        transaction: tx,
      );

      final spark = await SparkSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (spark == null || spark.status != ActivityStatus.active) {
        throw ThangoException(
          code: 'spark_not_active',
          message: 'Pass-the-Spark is not active.',
        );
      }
      if (spark.pendingTransferId != transferId) {
        throw ThangoException(
          code: 'stale_transfer',
          message: 'This spark transfer is no longer active.',
        );
      }

      final pending = await SparkTransfer.db.findById(
        session,
        transferId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (pending == null ||
          pending.transferStatus != 'pending' ||
          pending.toParticipantId != caller.id ||
          pending.fromParticipantId != spark.currentOwnerId) {
        throw ThangoException(
          code: 'forbidden',
          message: 'You are not the intended receiver of this spark.',
        );
      }

      final accepted = await SparkTransfer.db.updateRow(
        session,
        pending.copyWith(
          transferStatus: 'accepted',
          resolvedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      await SparkSession.db.updateRow(
        session,
        spark.copyWith(
          currentOwnerId: caller.id,
          pendingTransferId: null,
          transferCount: spark.transferCount + 1,
          version: spark.version + 1,
        ),
        transaction: tx,
      );

      final snap = await _buildSnapshot(session, roomId, transaction: tx);
      return (snap, accepted);
    });

    await session.messages.postMessage(
      RoomAuth.sparkChannel(roomId),
      SparkEvent(
        eventType: 'sparkOwnerChanged',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
        transfer: transfer,
      ),
    );
    return snapshot;
  }

  /// Rejects (or cancels) a pending spark transfer.
  Future<SparkSnapshot> rejectSparkTransfer(
    Session session, {
    required int roomId,
    required String sessionToken,
    required int transferId,
  }) async {
    final (snapshot, transfer) = await session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        allowSpectator: false,
        transaction: tx,
      );

      final spark = await SparkSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (spark == null || spark.pendingTransferId != transferId) {
        throw ThangoException(
          code: 'stale_transfer',
          message: 'This spark transfer is no longer active.',
        );
      }

      final pending = await SparkTransfer.db.findById(
        session,
        transferId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (pending == null || pending.transferStatus != 'pending') {
        throw ThangoException(
          code: 'stale_transfer',
          message: 'Transfer already resolved.',
        );
      }
      final isAllowed =
          pending.toParticipantId == caller.id ||
          pending.fromParticipantId == caller.id ||
          caller.role == ParticipantRole.host;
      if (!isAllowed) {
        throw ThangoException(
          code: 'forbidden',
          message: 'Not authorized to reject this transfer.',
        );
      }

      final status = pending.fromParticipantId == caller.id
          ? 'cancelled'
          : 'rejected';
      final updated = await SparkTransfer.db.updateRow(
        session,
        pending.copyWith(
          transferStatus: status,
          resolvedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      await SparkSession.db.updateRow(
        session,
        spark.copyWith(
          pendingTransferId: null,
          version: spark.version + 1,
        ),
        transaction: tx,
      );

      final snap = await _buildSnapshot(session, roomId, transaction: tx);
      return (snap, updated);
    });

    await session.messages.postMessage(
      RoomAuth.sparkChannel(roomId),
      SparkEvent(
        eventType: 'sparkTransferRejected',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
        transfer: transfer,
      ),
    );
    return snapshot;
  }

  /// Returns transfer history for the active spark session.
  Future<List<SparkTransfer>> getSparkHistory(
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
    return snap.history;
  }

  /// Ends the Pass-the-Spark session (host only).
  Future<SparkSnapshot> endSparkSession(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async {
    final snapshot = await session.db.transaction((tx) async {
      await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        requireHost: true,
        transaction: tx,
      );
      final spark = await SparkSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (spark == null) {
        throw ThangoException(
          code: 'no_spark_session',
          message: 'No spark session found.',
        );
      }
      await SparkSession.db.updateRow(
        session,
        spark.copyWith(
          status: ActivityStatus.ended,
          pendingTransferId: null,
          endedAt: DateTime.now().toUtc(),
          version: spark.version + 1,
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
      return _buildSnapshot(session, roomId, transaction: tx);
    });

    await _broadcastRoomActivity(session, roomId, ActivityType.none);
    await session.messages.postMessage(
      RoomAuth.sparkChannel(roomId),
      SparkEvent(
        eventType: 'sparkSessionEnded',
        sessionId: snapshot.session.id!,
        version: snapshot.version,
        timestamp: DateTime.now().toUtc(),
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Real-time Pass-the-Spark stream with immediate snapshot.
  Stream<SparkEvent> watchSpark(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async* {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    final stream = session.messages.createStream<SparkEvent>(
      RoomAuth.sparkChannel(roomId),
    );
    final snap = await _buildSnapshot(session, roomId);
    yield SparkEvent(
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
