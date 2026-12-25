import 'package:test/test.dart';
import 'package:thango_nest_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given thango nest endpoints', (sessionBuilder, endpoints) {
    test(
      'creates room, joins player & spectator, runs all 5 activities, enforces auth & privacy',
      () async {
        // 1. Rooms & Roles
        final hostJoin = await endpoints.room.createRoom(
          sessionBuilder,
          roomName: 'Demo Night',
          hostNickname: 'HostMaya',
        );
        final roomId = hostJoin.snapshot.room.id!;
        final roomCode = hostJoin.snapshot.room.roomCode;
        final hostToken = hostJoin.sessionToken;

        final p1Join = await endpoints.room.joinRoom(
          sessionBuilder,
          roomCode: roomCode,
          nickname: 'Arun',
          asSpectator: false,
        );
        final p1Token = p1Join.sessionToken;

        final specJoin = await endpoints.room.joinRoom(
          sessionBuilder,
          roomCode: roomCode,
          nickname: 'Viewer',
          asSpectator: true,
        );
        final specToken = specJoin.sessionToken;

        final snap = await endpoints.room.getRoomSnapshot(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
        );
        expect(snap.participantCount, 3);

        // Unauthorized token rejected
        expect(
          () => endpoints.room.startRoom(
            sessionBuilder,
            roomId: roomId,
            sessionToken: p1Token,
          ),
          throwsA(isA<ThangoException>()),
        );

        await endpoints.room.startRoom(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
        );

        // 2. Pass-the-Spark
        final sparkStart = await endpoints.spark.startSparkSession(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
        );
        expect(sparkStart.session.currentOwnerId, hostJoin.participant.id);

        final req = await endpoints.spark.requestSparkTransfer(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
          toParticipantId: p1Join.participant.id!,
          edgeDirection: 'right',
        );
        expect(req.pendingTransfer, isNotNull);

        final accepted = await endpoints.spark.acceptSparkTransfer(
          sessionBuilder,
          roomId: roomId,
          sessionToken: p1Token,
          transferId: req.pendingTransfer!.id!,
        );
        expect(accepted.session.currentOwnerId, p1Join.participant.id);
        expect(accepted.session.transferCount, 1);

        // 3. Blind-Canvas
        await endpoints.canvas.startCanvasSession(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
          promptTitle: 'Sunset',
        );
        await endpoints.canvas.submitCanvasStroke(
          sessionBuilder,
          roomId: roomId,
          sessionToken: p1Token,
          pointsJson: '[[0.1,0.1],[0.8,0.8]]',
          strokeColor: 0xFFFF6B4A,
          strokeWidth: 5.0,
        );
        await endpoints.canvas.submitCanvasStroke(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
          pointsJson: '[[0.2,0.2],[0.7,0.3]]',
          strokeColor: 0xFFFFB84D,
          strokeWidth: 4.0,
        );
        // Before reveal, player sees only their own stroke
        final blindStrokes = await endpoints.canvas.getCanvasStrokes(
          sessionBuilder,
          roomId: roomId,
          sessionToken: p1Token,
        );
        expect(blindStrokes.length, 1);

        final revealed = await endpoints.canvas.revealCanvas(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
        );
        expect(revealed.strokes.length, 2);

        // 4. Concert Mode
        final concert = await endpoints.concert.startConcert(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
          pattern: 'aurora',
          primaryColor: 0xFFFF6B4A,
          secondaryColor: 0xFFFFB84D,
          intensity: 0.85,
          beatIntervalMs: 600,
        );
        expect(concert.session.activePattern, 'aurora');
        final waved = await endpoints.concert.scheduleConcertWave(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
          delayMs: 1200,
          waveLabel: 'Room Wave',
        );
        expect(waved.recentEvents, isNotEmpty);

        // 5. Tug-of-War (Spectator blocked from pulling)
        await endpoints.tug.startTugSession(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
        );
        expect(
          () => endpoints.tug.joinTugTeam(
            sessionBuilder,
            roomId: roomId,
            sessionToken: specToken,
            team: 'A',
          ),
          throwsA(isA<ThangoException>()),
        );
        await endpoints.tug.joinTugTeam(
          sessionBuilder,
          roomId: roomId,
          sessionToken: p1Token,
          team: 'A',
        );
        final afterPull = await endpoints.tug.submitTugInput(
          sessionBuilder,
          roomId: roomId,
          sessionToken: p1Token,
        );
        expect(afterPull.session.teamAScore, 1.0);
        expect(afterPull.session.ropePosition, lessThan(0.0));

        // 6. CrowdQuest (Privacy + answer hash validation)
        final quest = await endpoints.quest.startQuest(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
          templateId: 'midnight_lighthouse',
        );
        expect(quest.revealedClues, isEmpty);
        expect(quest.revealedAnswer, isNull);

        final p1Clues = await endpoints.quest.getMySecretClue(
          sessionBuilder,
          roomId: roomId,
          sessionToken: p1Token,
        );
        expect(p1Clues, isNotEmpty);

        final wrong = await endpoints.quest.submitQuestGuess(
          sessionBuilder,
          roomId: roomId,
          sessionToken: p1Token,
          answer: 'wrong',
        );
        expect(wrong.isSolved, isFalse);
        expect(wrong.guessesRemaining, 4);

        final solved = await endpoints.quest.submitQuestGuess(
          sessionBuilder,
          roomId: roomId,
          sessionToken: p1Token,
          answer: 'maya',
        );
        expect(solved.isSolved, isTrue);
        expect(solved.revealedAnswer, 'Maya');
        expect(solved.revealedClues.length, 6);

        // End room
        final ended = await endpoints.room.endRoom(
          sessionBuilder,
          roomId: roomId,
          sessionToken: hostToken,
        );
        expect(ended.room.status, RoomStatus.ended);
      },
    );
  });
}
