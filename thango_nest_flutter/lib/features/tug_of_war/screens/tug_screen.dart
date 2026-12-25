import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widgets/live_status_indicator.dart';
import '../../rooms/providers/room_provider.dart';
import '../providers/tug_provider.dart';

/// Server-authoritative Live Tug-of-War game screen.
class TugScreen extends ConsumerStatefulWidget {
  const TugScreen({super.key});

  @override
  ConsumerState<TugScreen> createState() => _TugScreenState();
}

class _TugScreenState extends ConsumerState<TugScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(tugControllerProvider.notifier).connect());
  }

  String _nameFor(List<Participant> participants, int id) {
    for (final p in participants) {
      if (p.id == id) return p.nickname;
    }
    return 'Player';
  }

  @override
  Widget build(BuildContext context) {
    final roomState = ref.watch(roomControllerProvider);
    final tugState = ref.watch(tugControllerProvider);
    final snap = tugState.snapshot;
    final me = roomState.me;
    final textTheme = Theme.of(context).textTheme;

    if (snap == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Live Tug-of-War')),
        body: Center(
          child: tugState.error != null
              ? Text(tugState.error!)
              : const CircularProgressIndicator(),
        ),
      );
    }

    final session = snap.session;
    final myMember = snap.members
        .where((m) => m.participantId == me?.id)
        .firstOrNull;
    final normalizedRope = ((session.ropePosition + 1.0) / 2.0).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Tug-of-War'),
        actions: [
          if (roomState.isHost) ...[
            TextButton(
              onPressed: () => ref.read(tugControllerProvider.notifier).reset(),
              child: const Text('Reset'),
            ),
            TextButton(
              onPressed: () async {
                await ref.read(tugControllerProvider.notifier).endSession();
                if (context.mounted) Navigator.of(context).pop();
              },
              child: const Text('End'),
            ),
          ],
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              children: [
                if (tugState.error != null) ...[
                  Text(
                    tugState.error!,
                    style: const TextStyle(color: AppColors.disconnected),
                  ),
                  const SizedBox(height: 10),
                ],
                if (session.winningTeam != null) ...[
                  LiveStatusIndicator(
                    label: 'TEAM ${session.winningTeam} WINS!',
                    color: session.winningTeam == 'A'
                        ? AppColors.ember
                        : AppColors.lagoon,
                  ),
                  const SizedBox(height: 12),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TEAM A',
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.ember,
                          ),
                        ),
                        Text(
                          '${session.teamAScore.toInt()} pulls',
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'TEAM B',
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.lagoon,
                          ),
                        ),
                        Text(
                          '${session.teamBScore.toInt()} pulls',
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 60,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final w = constraints.maxWidth;
                      return Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            height: 12,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(999),
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.ember,
                                  AppColors.marigold,
                                  AppColors.lagoon,
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: 2,
                            height: 34,
                            color: Colors.white54,
                          ),
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 120),
                            left: (normalizedRope * (w - 38)).clamp(
                              0.0,
                              w - 38,
                            ),
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                border: Border.all(
                                  color: session.ropePosition <= 0
                                      ? AppColors.ember
                                      : AppColors.lagoon,
                                  width: 4,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 22),
                if (!roomState.isSpectator) ...[
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.ember,
                            foregroundColor: const Color(0xFF1A0E0A),
                          ),
                          onPressed: () => ref
                              .read(tugControllerProvider.notifier)
                              .joinTeam('A'),
                          child: Text(
                            myMember?.team == 'A' ? 'Team A ✓' : 'Join Team A',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.lagoon,
                            foregroundColor: const Color(0xFF06201E),
                          ),
                          onPressed: () => ref
                              .read(tugControllerProvider.notifier)
                              .joinTeam('B'),
                          child: Text(
                            myMember?.team == 'B' ? 'Team B ✓' : 'Join Team B',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  if (myMember != null && session.winningTeam == null)
                    GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        ref.read(tugControllerProvider.notifier).pull();
                      },
                      child: Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: myMember.team == 'A'
                              ? AppColors.ember
                              : AppColors.lagoon,
                          boxShadow: [
                            BoxShadow(
                              color:
                                  (myMember.team == 'A'
                                          ? AppColors.ember
                                          : AppColors.lagoon)
                                      .withValues(alpha: 0.45),
                              blurRadius: 30,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            'PULL!',
                            style: textTheme.displayMedium?.copyWith(
                              color: const Color(0xFF161013),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
                const SizedBox(height: 24),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Leaderboard', style: textTheme.titleMedium),
                        const SizedBox(height: 8),
                        if (snap.members.isEmpty)
                          const Text('Pick a team to enter the match!')
                        else
                          for (final m in snap.members)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children: [
                                  Text(
                                    'Team ${m.team}',
                                    style: TextStyle(
                                      color: m.team == 'A'
                                          ? AppColors.ember
                                          : AppColors.lagoon,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      _nameFor(
                                        roomState.participants,
                                        m.participantId,
                                      ),
                                    ),
                                  ),
                                  Text('${m.totalPulls} pulls'),
                                ],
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
}
