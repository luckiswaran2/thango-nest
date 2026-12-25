import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widgets/live_status_indicator.dart';
import '../../../widgets/participant_avatar.dart';
import '../../rooms/providers/room_provider.dart';
import '../providers/spark_provider.dart';

/// Synchronized Pass-the-Spark screen with edge-portal receiver effect.
class SparkScreen extends ConsumerStatefulWidget {
  const SparkScreen({super.key});

  @override
  ConsumerState<SparkScreen> createState() => _SparkScreenState();
}

class _SparkScreenState extends ConsumerState<SparkScreen>
    with SingleTickerProviderStateMixin {
  String _selectedDirection = 'right';
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(sparkControllerProvider.notifier).connect(),
    );
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  String _nameFor(List<Participant> participants, int? id) {
    for (final p in participants) {
      if (p.id == id) return p.nickname;
    }
    return 'Player';
  }

  Alignment _portalAlignment(String dir) => switch (dir) {
    'left' => Alignment.centerLeft,
    'top' => Alignment.topCenter,
    'bottom' => Alignment.bottomCenter,
    _ => Alignment.centerRight,
  };

  @override
  Widget build(BuildContext context) {
    final roomState = ref.watch(roomControllerProvider);
    final sparkState = ref.watch(sparkControllerProvider);
    final snap = sparkState.snapshot;
    final me = roomState.me;
    final participants = roomState.participants;
    final textTheme = Theme.of(context).textTheme;

    if (snap == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Pass-the-Spark')),
        body: Center(
          child: sparkState.error != null
              ? Text(sparkState.error!)
              : const CircularProgressIndicator(),
        ),
      );
    }

    final session = snap.session;
    final pending = snap.pendingTransfer;
    final isOwner = session.currentOwnerId == me?.id;
    final isReceiver = pending != null && pending.toParticipantId == me?.id;
    final isSenderPending =
        pending != null && pending.fromParticipantId == me?.id;
    final ownerName = _nameFor(participants, session.currentOwnerId);
    final eligibleTargets = participants
        .where((p) => p.id != me?.id && p.role != ParticipantRole.spectator)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pass-the-Spark'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: LiveStatusIndicator(
              label: '${session.transferCount} passes',
              color: AppColors.marigold,
              compact: true,
            ),
          ),
          if (roomState.isHost)
            TextButton(
              onPressed: () async {
                await ref.read(sparkControllerProvider.notifier).endSession();
                if (context.mounted) Navigator.of(context).pop();
              },
              child: const Text('End'),
            ),
        ],
      ),
      body: Stack(
        children: [
          if (isReceiver)
            AnimatedBuilder(
              animation: _pulse,
              builder: (context, _) {
                return Align(
                  alignment: _portalAlignment(pending.edgeDirection),
                  child: Container(
                    width:
                        pending.edgeDirection == 'left' ||
                            pending.edgeDirection == 'right'
                        ? 44 + _pulse.value * 26
                        : double.infinity,
                    height:
                        pending.edgeDirection == 'top' ||
                            pending.edgeDirection == 'bottom'
                        ? 44 + _pulse.value * 26
                        : double.infinity,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        radius: 1.2,
                        colors: [
                          AppColors.marigold.withValues(alpha: 0.9),
                          AppColors.ember.withValues(alpha: 0.45),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  children: [
                    if (sparkState.error != null) ...[
                      Text(
                        sparkState.error!,
                        style: const TextStyle(color: AppColors.disconnected),
                      ),
                      const SizedBox(height: 12),
                    ],
                    AnimatedBuilder(
                      animation: _pulse,
                      builder: (context, _) {
                        final glow = 24 + _pulse.value * 24;
                        return Container(
                          width: 156,
                          height: 156,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: isOwner
                                ? AppColors.emberGlow
                                : LinearGradient(
                                    colors: [
                                      AppColors.darkCard,
                                      AppColors.ember.withValues(alpha: 0.25),
                                    ],
                                  ),
                            boxShadow: [
                              if (isOwner || isReceiver)
                                BoxShadow(
                                  color: AppColors.ember.withValues(
                                    alpha: 0.4 + _pulse.value * 0.3,
                                  ),
                                  blurRadius: glow,
                                  spreadRadius: 4 + _pulse.value * 6,
                                ),
                            ],
                          ),
                          child: Icon(
                            Icons.bolt_rounded,
                            size: 76,
                            color: isOwner
                                ? const Color(0xFF1A0E0A)
                                : AppColors.marigold,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isReceiver
                          ? 'Incoming spark from ${_nameFor(participants, pending.fromParticipantId)}!'
                          : isOwner
                          ? 'You hold the Spark'
                          : '$ownerName holds the Spark',
                      style: textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 18),
                    if (isReceiver)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Text(
                                'Portal opened on your ${pending.edgeDirection.toUpperCase()} edge',
                                style: textTheme.titleMedium,
                              ),
                              const SizedBox(height: 14),
                              Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: [
                                  FilledButton.icon(
                                    onPressed: () {
                                      HapticFeedback.heavyImpact();
                                      ref
                                          .read(
                                            sparkControllerProvider.notifier,
                                          )
                                          .acceptTransfer(pending.id!);
                                    },
                                    icon: const Icon(Icons.flash_on_rounded),
                                    label: const Text('Catch Spark!'),
                                  ),
                                  OutlinedButton(
                                    onPressed: () => ref
                                        .read(sparkControllerProvider.notifier)
                                        .rejectTransfer(pending.id!),
                                    child: const Text('Decline'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    if (isSenderPending)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              const CircularProgressIndicator(strokeWidth: 2),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Waiting for ${_nameFor(participants, pending.toParticipantId)} to catch the spark...',
                                ),
                              ),
                              TextButton(
                                onPressed: () => ref
                                    .read(sparkControllerProvider.notifier)
                                    .rejectTransfer(pending.id!),
                                child: const Text('Cancel'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    if (isOwner && !isSenderPending) ...[
                      const SizedBox(height: 8),
                      Text(
                        '1. Pick portal edge',
                        style: textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(value: 'left', label: Text('Left')),
                          ButtonSegment(value: 'top', label: Text('Top')),
                          ButtonSegment(value: 'right', label: Text('Right')),
                          ButtonSegment(value: 'bottom', label: Text('Bottom')),
                        ],
                        selected: {_selectedDirection},
                        onSelectionChanged: (s) =>
                            setState(() => _selectedDirection = s.first),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '2. Send spark to a player',
                        style: textTheme.titleSmall,
                      ),
                      const SizedBox(height: 12),
                      if (eligibleTargets.isEmpty)
                        const Text(
                          'Waiting for another player to join the room...',
                        )
                      else
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          alignment: WrapAlignment.center,
                          children: [
                            for (final target in eligibleTargets)
                              ActionChip(
                                avatar: ParticipantAvatar(
                                  nickname: target.nickname,
                                  size: 28,
                                ),
                                label: Text('Send to ${target.nickname}'),
                                onPressed: () {
                                  HapticFeedback.mediumImpact();
                                  ref
                                      .read(sparkControllerProvider.notifier)
                                      .requestTransfer(
                                        toParticipantId: target.id!,
                                        edgeDirection: _selectedDirection,
                                      );
                                },
                              ),
                          ],
                        ),
                    ],
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Transfer History (${snap.history.length})',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: 10),
                            if (snap.history.isEmpty)
                              const Text('No passes yet.')
                            else
                              for (final item in snap.history.take(10))
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.bolt_rounded,
                                        size: 16,
                                        color: AppColors.marigold,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          '${_nameFor(participants, item.fromParticipantId)} → ${_nameFor(participants, item.toParticipantId)} (${item.edgeDirection})',
                                        ),
                                      ),
                                      Text(
                                        item.transferStatus.toUpperCase(),
                                        style: textTheme.labelMedium,
                                      ),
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
        ],
      ),
    );
  }
}
