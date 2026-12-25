import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widgets/host_control_panel.dart';
import '../../../widgets/live_status_indicator.dart';
import '../../../widgets/participant_grid.dart';
import '../../../widgets/qr_code_widget.dart';
import '../../../widgets/room_code_card.dart';
import '../../concert_mode/providers/concert_provider.dart';
import '../../concert_mode/screens/concert_screen.dart';
import '../../crowd_quest/providers/quest_provider.dart';
import '../../crowd_quest/screens/quest_screen.dart';
import '../../pass_the_spark/providers/spark_provider.dart';
import '../../pass_the_spark/screens/spark_screen.dart';
import '../../together_draw/providers/canvas_provider.dart';
import '../../together_draw/screens/canvas_screen.dart';
import '../../tug_of_war/providers/tug_provider.dart';
import '../../tug_of_war/screens/tug_screen.dart';
import '../providers/room_provider.dart';

/// Unified live lobby (HostLobby, PlayerLobby, and RoomEnded states).
class RoomLobbyScreen extends ConsumerWidget {
  const RoomLobbyScreen({super.key});

  Future<void> _openActivity(
    BuildContext context,
    WidgetRef ref,
    ActivityType activity, {
    required bool isHost,
  }) async {
    Widget screen;
    switch (activity) {
      case ActivityType.passTheSpark:
        if (isHost) {
          await ref.read(sparkControllerProvider.notifier).startSession();
        } else {
          await ref.read(sparkControllerProvider.notifier).connect();
        }
        screen = const SparkScreen();
      case ActivityType.togetherDraw:
        if (isHost) {
          await ref.read(canvasControllerProvider.notifier).startSession();
        } else {
          await ref.read(canvasControllerProvider.notifier).connect();
        }
        screen = const CanvasScreen();
      case ActivityType.concertMode:
        if (isHost) {
          await ref.read(concertControllerProvider.notifier).startConcert();
        } else {
          await ref.read(concertControllerProvider.notifier).connect();
        }
        screen = const ConcertScreen();
      case ActivityType.tugOfWar:
        if (isHost) {
          await ref.read(tugControllerProvider.notifier).startSession();
        } else {
          await ref.read(tugControllerProvider.notifier).connect();
        }
        screen = const TugScreen();
      case ActivityType.crowdQuest:
        if (isHost) {
          await ref.read(questControllerProvider.notifier).startQuest();
        } else {
          await ref.read(questControllerProvider.notifier).connect();
        }
        screen = const QuestScreen();
      case ActivityType.none:
        return;
    }
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roomControllerProvider);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    if (!state.inRoom) {
      return Scaffold(
        appBar: AppBar(title: const Text('Room Lobby')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                state.error ?? 'You are not connected to a room.',
                style: textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Back Home'),
              ),
            ],
          ),
        ),
      );
    }

    final room = state.room!;
    final isHost = state.isHost;

    // RoomEndedScreen state
    if (state.isEnded) {
      return Scaffold(
        appBar: AppBar(title: Text(room.roomName)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.celebration_rounded,
                        size: 56,
                        color: AppColors.marigold,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Session Ended',
                        style: textTheme.headlineLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Thanks for sharing "${room.roomName}" with ${state.participants.length} participant(s).',
                        style: textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 22),
                      FilledButton(
                        onPressed: () async {
                          await ref
                              .read(roomControllerProvider.notifier)
                              .exitLocal();
                          if (context.mounted) Navigator.of(context).pop();
                        },
                        child: const Text('Back to Home'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final qrPayload = 'thangonest://room/${room.roomCode}';
    final statusLabel = switch (room.status) {
      RoomStatus.waiting => 'Waiting in lobby',
      RoomStatus.live => 'Room Live',
      RoomStatus.ended => 'Ended',
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(room.roomName),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: LiveStatusIndicator(
              label: state.streamConnected ? 'Synced' : 'Reconnecting',
              color: state.streamConnected
                  ? AppColors.connected
                  : AppColors.connecting,
              compact: true,
            ),
          ),
          IconButton(
            tooltip: 'Leave room',
            onPressed: () async {
              await ref.read(roomControllerProvider.notifier).leaveRoom();
              if (context.mounted) Navigator.of(context).pop();
            },
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.error != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.errorContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      state.error!,
                      style: TextStyle(color: colors.onErrorContainer),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                        minWidth: 280,
                        maxWidth: 460,
                      ),
                      child: RoomCodeCard(
                        roomCode: room.roomCode,
                        roomName:
                            '$statusLabel · ${state.participants.length} joined',
                      ),
                    ),
                    Center(
                      child: QRCodeWidget(
                        data: qrPayload,
                        size: 168,
                        caption: 'Scan to join ${room.roomCode}',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (room.currentActivity != ActivityType.none) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.play_circle_filled_rounded,
                            color: AppColors.ember,
                            size: 32,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Live Activity: ${_activityTitle(room.currentActivity)}',
                                  style: textTheme.titleMedium,
                                ),
                                Text(
                                  'Tap Join Activity to enter at the latest synced state.',
                                  style: textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          FilledButton(
                            onPressed: () => _openActivity(
                              context,
                              ref,
                              room.currentActivity,
                              isHost: false,
                            ),
                            child: const Text('Enter Now'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Participants (${state.participants.length})',
                              style: textTheme.titleLarge,
                            ),
                            const Spacer(),
                            if (!state.streamConnected)
                              TextButton.icon(
                                onPressed: () => ref
                                    .read(roomControllerProvider.notifier)
                                    .reconnectStream(),
                                icon: const Icon(Icons.refresh_rounded),
                                label: const Text('Reconnect'),
                              ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        ParticipantGrid(
                          participants: [
                            for (final p in state.participants)
                              ParticipantDisplayItem(
                                nickname: p.role == ParticipantRole.spectator
                                    ? '${p.nickname} (view)'
                                    : p.nickname,
                                isHost: p.role == ParticipantRole.host,
                                isConnected: p.isConnected,
                              ),
                          ],
                        ),
                        if (isHost && state.participants.length > 1) ...[
                          const Divider(height: 24),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final p in state.participants)
                                if (p.id != state.me?.id)
                                  InputChip(
                                    label: Text(p.nickname),
                                    onDeleted: () => ref
                                        .read(roomControllerProvider.notifier)
                                        .removeParticipant(p.id!),
                                  ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                if (isHost)
                  HostControlPanel(
                    title: 'Launch an Experience for Everyone',
                    subtitle:
                        'Every connected phone updates simultaneously via Serverpod streams.',
                    actions: [
                      if (room.status == RoomStatus.waiting)
                        FilledButton.icon(
                          onPressed: () => ref
                              .read(roomControllerProvider.notifier)
                              .startRoom(),
                          icon: const Icon(Icons.play_arrow_rounded),
                          label: const Text('Start Room'),
                        ),
                      _activityButton(
                        context,
                        ref,
                        ActivityType.passTheSpark,
                        'Pass-the-Spark',
                        Icons.bolt_rounded,
                        AppColors.ember,
                      ),
                      _activityButton(
                        context,
                        ref,
                        ActivityType.togetherDraw,
                        'Blind-Canvas',
                        Icons.brush_rounded,
                        AppColors.berry,
                      ),
                      _activityButton(
                        context,
                        ref,
                        ActivityType.concertMode,
                        'Concert Mode',
                        Icons.waves_rounded,
                        AppColors.marigold,
                      ),
                      _activityButton(
                        context,
                        ref,
                        ActivityType.tugOfWar,
                        'Tug-of-War',
                        Icons.swap_horiz_rounded,
                        AppColors.lagoon,
                      ),
                      _activityButton(
                        context,
                        ref,
                        ActivityType.crowdQuest,
                        'CrowdQuest',
                        Icons.key_rounded,
                        AppColors.indigo,
                      ),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colors.error,
                        ),
                        onPressed: () =>
                            ref.read(roomControllerProvider.notifier).endRoom(),
                        icon: const Icon(Icons.stop_circle_outlined),
                        label: const Text('End Room'),
                      ),
                    ],
                  )
                else
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.hourglass_top_rounded,
                            color: AppColors.marigold,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              state.isSpectator
                                  ? 'Watching in read-only Spectator mode. Waiting for the host to launch an activity.'
                                  : 'You are in! Waiting for the host to launch the next shared activity.',
                              style: textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _activityButton(
    BuildContext context,
    WidgetRef ref,
    ActivityType type,
    String label,
    IconData icon,
    Color color,
  ) {
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: color,
        foregroundColor: const Color(0xFF161013),
      ),
      onPressed: () => _openActivity(context, ref, type, isHost: true),
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }

  String _activityTitle(ActivityType type) => switch (type) {
    ActivityType.passTheSpark => 'Pass-the-Spark',
    ActivityType.togetherDraw => 'Blind-Canvas',
    ActivityType.concertMode => 'Concert Mode',
    ActivityType.tugOfWar => 'Live Tug-of-War',
    ActivityType.crowdQuest => 'CrowdQuest',
    ActivityType.none => 'Lobby',
  };
}
