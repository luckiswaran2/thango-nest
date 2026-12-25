import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/theme/app_colors.dart';
import '../../rooms/providers/room_provider.dart';
import '../providers/concert_provider.dart';

/// Full-screen synchronized Concert Mode with server clock-offset animation.
class ConcertScreen extends ConsumerStatefulWidget {
  const ConcertScreen({super.key});

  @override
  ConsumerState<ConcertScreen> createState() => _ConcertScreenState();
}

class _ConcertScreenState extends ConsumerState<ConcertScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ticker = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 60),
  )..repeat();

  static const _patterns = ['wave', 'pulse', 'aurora', 'rings', 'sunset'];
  static const _palettes = [
    (0xFFFF6B4A, 0xFFFFB84D, 'Ember'),
    (0xFF2CC2B4, 0xFF7B84FF, 'Lagoon'),
    (0xFFD16B9D, 0xFFFFB84D, 'Rose Gold'),
    (0xFF7B84FF, 0xFFD16B9D, 'Twilight'),
  ];

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(concertControllerProvider.notifier).connect(),
    );
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final roomState = ref.watch(roomControllerProvider);
    final concertState = ref.watch(concertControllerProvider);
    final snap = concertState.snapshot;

    if (snap == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Concert Mode')),
        body: Center(
          child: concertState.error != null
              ? Text(concertState.error!)
              : const CircularProgressIndicator(),
        ),
      );
    }

    final session = snap.session;
    final primary = Color(session.activeColor);
    final secondary = Color(session.secondaryColor);
    final isPaused = session.status == ActivityStatus.paused;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Concert Mode'),
        actions: [
          IconButton(
            tooltip: concertState.reducedMotion
                ? 'Enable smooth waves'
                : 'Reduced motion',
            onPressed: () => ref
                .read(concertControllerProvider.notifier)
                .toggleReducedMotion(),
            icon: Icon(
              concertState.reducedMotion
                  ? Icons.motion_photos_off_rounded
                  : Icons.motion_photos_on_rounded,
            ),
          ),
          IconButton(
            tooltip: concertState.muted ? 'Unmute cue' : 'Mute cue',
            onPressed: () =>
                ref.read(concertControllerProvider.notifier).toggleMute(),
            icon: Icon(
              concertState.muted
                  ? Icons.volume_off_rounded
                  : Icons.volume_up_rounded,
            ),
          ),
          if (roomState.isHost)
            TextButton(
              onPressed: () async {
                await ref.read(concertControllerProvider.notifier).endConcert();
                if (context.mounted) Navigator.of(context).pop();
              },
              child: const Text('End'),
            ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBuilder(
            animation: _ticker,
            builder: (context, _) {
              final serverNowMs =
                  DateTime.now().toUtc().millisecondsSinceEpoch +
                  concertState.clockOffsetMs;
              final elapsedMs =
                  serverNowMs - session.startAt.toUtc().millisecondsSinceEpoch;
              final beatPhase = concertState.reducedMotion || isPaused
                  ? 0.25
                  : (elapsedMs / math.max(350, session.beatIntervalMs)) *
                        math.pi;
              final wave =
                  (math.sin(beatPhase) * 0.5 + 0.5) * session.intensity;

              return DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(
                      session.activePattern == 'wave'
                          ? math.sin(beatPhase * 0.4) * 0.6
                          : 0,
                      session.activePattern == 'aurora'
                          ? math.cos(beatPhase * 0.3) * 0.5
                          : 0,
                    ),
                    radius: session.activePattern == 'rings'
                        ? 0.55 + wave * 0.9
                        : 1.0 + wave * 0.4,
                    colors: [
                      primary.withValues(
                        alpha: (0.45 + wave * 0.5).clamp(0.15, 0.95),
                      ),
                      secondary.withValues(
                        alpha: (0.3 + wave * 0.35).clamp(0.1, 0.8),
                      ),
                      AppColors.darkCanvas,
                    ],
                  ),
                ),
                child: Center(
                  child: Container(
                    width: 140 + wave * 120,
                    height: 140 + wave * 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(
                          alpha: 0.28 + wave * 0.3,
                        ),
                        width: 2.5,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        isPaused
                            ? 'PAUSED'
                            : session.activePattern.toUpperCase(),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          if (roomState.isHost)
            Positioned(
              left: 16,
              right: 16,
              bottom: 20,
              child: SafeArea(
                child: Card(
                  color: Colors.black.withValues(alpha: 0.58),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              for (final p in _patterns)
                                Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: ChoiceChip(
                                    label: Text(p),
                                    selected: session.activePattern == p,
                                    onSelected: (_) => ref
                                        .read(
                                          concertControllerProvider.notifier,
                                        )
                                        .changePattern(p),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: [
                            for (final pal in _palettes)
                              ActionChip(
                                backgroundColor: Color(pal.$1),
                                label: Text(
                                  pal.$3,
                                  style: const TextStyle(
                                    color: Color(0xFF171114),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                onPressed: () => ref
                                    .read(concertControllerProvider.notifier)
                                    .changeColor(pal.$1, pal.$2),
                              ),
                            FilledButton.icon(
                              onPressed: () => ref
                                  .read(concertControllerProvider.notifier)
                                  .triggerWave(),
                              icon: const Icon(Icons.waves_rounded, size: 18),
                              label: const Text('Wave'),
                            ),
                            OutlinedButton(
                              onPressed: () => ref
                                  .read(concertControllerProvider.notifier)
                                  .togglePause(),
                              child: Text(isPaused ? 'Resume' : 'Pause'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
