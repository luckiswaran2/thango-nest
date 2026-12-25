import 'package:serverpod/serverpod.dart';

import '../core/quest_mysteries.dart';
import '../core/room_auth.dart';
import '../generated/protocol.dart';

/// Privacy-enforced CrowdQuest (One-Secret-Per-Phone) endpoint.
///
/// Unrevealed clues and `answerHash` / `answerReveal` are NEVER included in
/// snapshots returned to players.
class QuestEndpoint extends Endpoint {
  Future<QuestSnapshot> _buildSnapshot(
    Session session,
    int roomId, {
    Transaction? transaction,
  }) async {
    final quest = await QuestSession.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      transaction: transaction,
    );
    if (quest == null) {
      throw ThangoException(
        code: 'no_quest_session',
        message: 'No CrowdQuest session in this room.',
      );
    }

    final participants = await Participant.db.find(
      session,
      where: (t) =>
          t.roomId.equals(roomId) &
          t.isRemoved.equals(false) &
          t.role.notEquals(ParticipantRole.spectator),
      transaction: transaction,
    );
    final allClues = await QuestClue.db.find(
      session,
      where: (t) => t.sessionId.equals(quest.id!),
      orderBy: (t) => t.clueOrder,
      transaction: transaction,
    );
    final guesses = await QuestGuess.db.find(
      session,
      where: (t) => t.sessionId.equals(quest.id!),
      orderBy: (t) => t.submittedAt.desc(),
      transaction: transaction,
    );

    final isRevealed =
        quest.isSolved ||
        quest.status == ActivityStatus.revealed ||
        quest.status == ActivityStatus.ended;

    return QuestSnapshot(
      sessionId: quest.id!,
      roomId: quest.roomId,
      status: quest.status,
      mysteryTitle: quest.mysteryTitle,
      mysteryDescription: quest.mysteryDescription,
      participantCount: participants.length,
      clueCount: allClues.length,
      guessesRemaining: quest.guessesRemaining,
      isSolved: quest.isSolved,
      winningParticipantId: quest.winningParticipantId,
      revealedAnswer: isRevealed ? quest.answerReveal : null,
      guesses: guesses,
      revealedClues: isRevealed
          ? allClues
          : allClues.where((c) => c.isRevealed).toList(),
      version: quest.version,
    );
  }

  /// Creates and assigns a CrowdQuest mystery from a template or custom input (host only).
  Future<QuestSnapshot> createQuest(
    Session session, {
    required int roomId,
    required String sessionToken,
    String? templateId,
    String? customTitle,
    String? customDescription,
    String? customAnswer,
    List<String>? customClues,
    int maxGuesses = 5,
  }) async {
    String title;
    String description;
    String answer;
    List<String> clues;

    if (customTitle != null &&
        customTitle.trim().isNotEmpty &&
        customAnswer != null &&
        customAnswer.trim().isNotEmpty &&
        customClues != null &&
        customClues.where((c) => c.trim().isNotEmpty).length >= 2) {
      title = customTitle.trim();
      description = (customDescription ?? '').trim().isEmpty
          ? 'Combine every secret clue in the room to solve the mystery.'
          : customDescription!.trim();
      answer = customAnswer.trim();
      clues = customClues
          .map((c) => c.trim())
          .where((c) => c.isNotEmpty)
          .toList();
    } else {
      final template = kBuiltInMysteries.firstWhere(
        (m) => m.id == templateId,
        orElse: () => kBuiltInMysteries.first,
      );
      title = template.title;
      description = template.description;
      answer = template.answer;
      clues = template.clues;
    }

    final answerHash = RoomAuth.sha256Hex(RoomAuth.normalizeAnswer(answer));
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

      final old = await QuestSession.db.find(
        session,
        where: (t) =>
            t.roomId.equals(roomId) & t.status.notEquals(ActivityStatus.ended),
        transaction: tx,
      );
      for (final s in old) {
        await QuestSession.db.updateRow(
          session,
          s.copyWith(
            status: ActivityStatus.ended,
            endedAt: now,
            version: s.version + 1,
          ),
          transaction: tx,
        );
      }

      final quest = await QuestSession.db.insertRow(
        session,
        QuestSession(
          roomId: roomId,
          status: ActivityStatus.active,
          mysteryTitle: title,
          mysteryDescription: description,
          answerHash: answerHash,
          answerReveal: answer,
          guessesRemaining: maxGuesses.clamp(1, 20),
          isSolved: false,
          version: 1,
          startedAt: now,
        ),
        transaction: tx,
      );

      final eligible = await Participant.db.find(
        session,
        where: (t) =>
            t.roomId.equals(roomId) &
            t.isRemoved.equals(false) &
            t.role.notEquals(ParticipantRole.spectator),
        orderBy: (t) => t.joinedAt,
        transaction: tx,
      );

      for (var i = 0; i < clues.length; i++) {
        final assigneeId = eligible.isEmpty
            ? null
            : eligible[i % eligible.length].id;
        await QuestClue.db.insertRow(
          session,
          QuestClue(
            sessionId: quest.id!,
            assignedParticipantId: assigneeId,
            clueContent: clues[i],
            clueOrder: i + 1,
            isRevealed: false,
          ),
          transaction: tx,
        );
      }

      await RoomAuth.bumpRoomVersion(
        session,
        room,
        status: RoomStatus.live,
        currentActivity: ActivityType.crowdQuest,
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
      RoomAuth.questChannel(roomId),
      QuestEvent(
        eventType: 'questStarted',
        sessionId: snapshot.sessionId,
        version: snapshot.version,
        timestamp: now,
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Convenience alias to start the default mystery.
  Future<QuestSnapshot> startQuest(
    Session session, {
    required int roomId,
    required String sessionToken,
    String? templateId,
  }) => createQuest(
    session,
    roomId: roomId,
    sessionToken: sessionToken,
    templateId: templateId,
  );

  /// Returns the public snapshot (never includes unrevealed clues or answer hash).
  Future<QuestSnapshot> getQuestSnapshot(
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

  /// Returns ONLY the secret clue(s) assigned to the authenticated caller.
  Future<List<QuestClue>> getMySecretClue(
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
      final quest = await QuestSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (quest == null) {
        throw ThangoException(
          code: 'no_quest_session',
          message: 'No active CrowdQuest session.',
        );
      }

      var mine = await QuestClue.db.find(
        session,
        where: (t) =>
            t.sessionId.equals(quest.id!) &
            t.assignedParticipantId.equals(caller.id!),
        orderBy: (t) => t.clueOrder,
        transaction: tx,
      );

      // If a late joiner arrived after creation, assign an unassigned clue if any.
      if (mine.isEmpty) {
        final unassigned = await QuestClue.db.findFirstRow(
          session,
          where: (t) =>
              t.sessionId.equals(quest.id!) &
              t.assignedParticipantId.equals(null),
          orderBy: (t) => t.clueOrder,
          transaction: tx,
        );
        if (unassigned != null) {
          final claimed = await QuestClue.db.updateRow(
            session,
            unassigned.copyWith(assignedParticipantId: caller.id),
            transaction: tx,
          );
          mine = [claimed];
        }
      }
      return mine;
    });
  }

  /// Submits a team guess and validates it against the server-only SHA-256 hash.
  Future<QuestSnapshot> submitQuestGuess(
    Session session, {
    required int roomId,
    required String sessionToken,
    required String answer,
  }) async {
    final cleaned = answer.trim();
    if (cleaned.isEmpty) {
      throw ThangoException(
        code: 'empty_guess',
        message: 'Enter a guess before submitting.',
      );
    }

    final normalizedHash = RoomAuth.sha256Hex(
      RoomAuth.normalizeAnswer(cleaned),
    );
    final now = DateTime.now().toUtc();
    var wasCorrect = false;

    final (snapshot, guess) = await session.db.transaction((tx) async {
      final caller = await RoomAuth.requireMember(
        session,
        roomId: roomId,
        sessionToken: sessionToken,
        allowSpectator: false,
        transaction: tx,
      );
      final quest = await QuestSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (quest == null || quest.status != ActivityStatus.active) {
        throw ThangoException(
          code: 'quest_not_active',
          message: 'CrowdQuest is not accepting guesses right now.',
        );
      }
      if (quest.isSolved || quest.guessesRemaining <= 0) {
        throw ThangoException(
          code: 'quest_closed',
          message: 'No guesses remaining for this mystery.',
        );
      }

      wasCorrect = normalizedHash == quest.answerHash;
      final createdGuess = await QuestGuess.db.insertRow(
        session,
        QuestGuess(
          sessionId: quest.id!,
          participantId: caller.id!,
          submittedAnswer: cleaned.length > 80
              ? cleaned.substring(0, 80)
              : cleaned,
          isCorrect: wasCorrect,
          submittedAt: now,
        ),
        transaction: tx,
      );

      if (wasCorrect) {
        final allClues = await QuestClue.db.find(
          session,
          where: (t) => t.sessionId.equals(quest.id!),
          transaction: tx,
        );
        for (final c in allClues) {
          await QuestClue.db.updateRow(
            session,
            c.copyWith(isRevealed: true),
            transaction: tx,
          );
        }
      }

      await QuestSession.db.updateRow(
        session,
        quest.copyWith(
          isSolved: wasCorrect ? true : quest.isSolved,
          winningParticipantId: wasCorrect
              ? caller.id
              : quest.winningParticipantId,
          guessesRemaining: wasCorrect
              ? quest.guessesRemaining
              : quest.guessesRemaining - 1,
          status: wasCorrect
              ? ActivityStatus.revealed
              : quest.guessesRemaining - 1 <= 0
              ? ActivityStatus.revealed
              : quest.status,
          version: quest.version + 1,
        ),
        transaction: tx,
      );

      final snap = await _buildSnapshot(session, roomId, transaction: tx);
      return (snap, createdGuess);
    });

    await session.messages.postMessage(
      RoomAuth.questChannel(roomId),
      QuestEvent(
        eventType: wasCorrect ? 'questSolved' : 'guessSubmitted',
        sessionId: snapshot.sessionId,
        version: snapshot.version,
        timestamp: now,
        snapshot: snapshot,
        guess: guess,
      ),
    );
    return snapshot;
  }

  Future<QuestSnapshot> getQuestStatus(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) => getQuestSnapshot(
    session,
    roomId: roomId,
    sessionToken: sessionToken,
  );

  /// Reveals all clues and the answer to the whole room (host only).
  Future<QuestSnapshot> revealQuestAnswer(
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
      final quest = await QuestSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (quest == null) {
        throw ThangoException(
          code: 'no_quest_session',
          message: 'No CrowdQuest session found.',
        );
      }
      final allClues = await QuestClue.db.find(
        session,
        where: (t) => t.sessionId.equals(quest.id!),
        transaction: tx,
      );
      for (final c in allClues) {
        await QuestClue.db.updateRow(
          session,
          c.copyWith(isRevealed: true),
          transaction: tx,
        );
      }
      await QuestSession.db.updateRow(
        session,
        quest.copyWith(
          status: ActivityStatus.revealed,
          version: quest.version + 1,
        ),
        transaction: tx,
      );
      return _buildSnapshot(session, roomId, transaction: tx);
    });

    await session.messages.postMessage(
      RoomAuth.questChannel(roomId),
      QuestEvent(
        eventType: 'answerRevealed',
        sessionId: snapshot.sessionId,
        version: snapshot.version,
        timestamp: now,
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Ends the CrowdQuest session (host only).
  Future<QuestSnapshot> endQuest(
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
      final quest = await QuestSession.db.findFirstRow(
        session,
        where: (t) => t.roomId.equals(roomId),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );
      if (quest == null) {
        throw ThangoException(
          code: 'no_quest_session',
          message: 'No CrowdQuest session found.',
        );
      }
      await QuestSession.db.updateRow(
        session,
        quest.copyWith(
          status: ActivityStatus.ended,
          endedAt: now,
          version: quest.version + 1,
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
      RoomAuth.questChannel(roomId),
      QuestEvent(
        eventType: 'questEnded',
        sessionId: snapshot.sessionId,
        version: snapshot.version,
        timestamp: now,
        snapshot: snapshot,
      ),
    );
    return snapshot;
  }

  /// Real-time CrowdQuest stream (never emits private clues or answer hashes).
  Stream<QuestEvent> watchQuest(
    Session session, {
    required int roomId,
    required String sessionToken,
  }) async* {
    await RoomAuth.requireMember(
      session,
      roomId: roomId,
      sessionToken: sessionToken,
    );
    final stream = session.messages.createStream<QuestEvent>(
      RoomAuth.questChannel(roomId),
    );
    final snap = await _buildSnapshot(session, roomId);
    yield QuestEvent(
      eventType: 'snapshot',
      sessionId: snap.sessionId,
      version: snap.version,
      timestamp: DateTime.now().toUtc(),
      snapshot: snap,
    );
    await for (final event in stream) {
      yield event;
    }
  }
}
