import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/theme/app_colors.dart';
import '../../../providers/core_providers.dart';
import '../../../widgets/activity_card.dart';
import '../../../widgets/connection_status_widget.dart';
import '../../../widgets/live_status_indicator.dart';

/// Landing screen introducing thango nest and live backend status.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final isWide = MediaQuery.sizeOf(context).width >= 820;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 40 : 20,
        vertical: 20,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TopBrandBar(isWide: isWide),
              const SizedBox(height: 28),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Expanded(flex: 6, child: _HeroCopy()),
                    const SizedBox(width: 28),
                    Expanded(
                      flex: 5,
                      child: _RoomPulseOrb(),
                    ),
                  ],
                )
              else ...[
                const _HeroCopy(),
                const SizedBox(height: 24),
                const _RoomPulseOrb(height: 210),
              ],
              const SizedBox(height: 28),
              const ConnectionStatusWidget(),
              const SizedBox(height: 36),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'One room, six shared moments',
                          style: textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Built step by step — create or join a room to launch any experience live.',
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => ref
                        .read(selectedDestinationProvider.notifier)
                        .select(AppDestination.activities),
                    icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                    label: const Text('See all'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 900
                      ? 3
                      : constraints.maxWidth >= 560
                      ? 2
                      : 1;
                  const gap = 16.0;
                  final itemWidth =
                      (constraints.maxWidth - gap * (columns - 1)) / columns;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final activity in kActivitiesCatalog.take(3))
                        SizedBox(
                          width: itemWidth,
                          child: ActivityCard(
                            activity: activity,
                            onTap: () => ref
                                .read(selectedDestinationProvider.notifier)
                                .select(AppDestination.activities),
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: colors.outline.withValues(alpha: 0.6),
                  ),
                ),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.layers_rounded,
                          color: AppColors.marigold,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            'All 6 real-time experiences built & wired to Serverpod 4',
                            style: textTheme.labelLarge,
                          ),
                        ),
                      ],
                    ),
                    const LiveStatusIndicator(
                      label: 'Ready for multi-device rooms',
                      color: AppColors.connected,
                      isActive: true,
                      compact: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBrandBar extends StatelessWidget {
  const _TopBrandBar({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: AppColors.emberGlow,
          ),
          child: const Icon(
            Icons.hub_rounded,
            color: Color(0xFF1A0E0A),
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppConstants.appName,
              style: textTheme.titleLarge?.copyWith(letterSpacing: -0.4),
            ),
            Text(
              AppConstants.tagline,
              style: textTheme.labelMedium,
            ),
          ],
        ),
        const Spacer(),
        if (!isWide) const ConnectionStatusWidget(compact: true),
      ],
    );
  }
}

class _HeroCopy extends ConsumerWidget {
  const _HeroCopy();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const LiveStatusIndicator(
          label: 'Here, Together · Live Room Platform',
          color: AppColors.ember,
          compact: true,
        ),
        const SizedBox(height: 18),
        Text(
          AppConstants.heroHeadline,
          style: textTheme.displayLarge,
        ),
        const SizedBox(height: 14),
        Text(
          AppConstants.heroSubtitle,
          style: textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () => ref
                  .read(selectedDestinationProvider.notifier)
                  .select(AppDestination.createRoom),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Create a Room'),
            ),
            OutlinedButton.icon(
              onPressed: () => ref
                  .read(selectedDestinationProvider.notifier)
                  .select(AppDestination.joinRoom),
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: const Text('Join with Code / QR'),
            ),
          ],
        ),
      ],
    );
  }
}

/// Calm, flash-free animated constellation symbolizing phones synced in a room.
class _RoomPulseOrb extends StatefulWidget {
  const _RoomPulseOrb({this.height = 290});

  final double height;

  @override
  State<_RoomPulseOrb> createState() => _RoomPulseOrbState();
}

class _RoomPulseOrbState extends State<_RoomPulseOrb>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 7),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: RadialGradient(
          radius: 1.0,
          colors: [
            AppColors.ember.withValues(alpha: isDark ? 0.22 : 0.16),
            AppColors.marigold.withValues(alpha: isDark ? 0.08 : 0.06),
            colors.surfaceContainerLow,
          ],
        ),
        border: Border.all(
          color: AppColors.ember.withValues(alpha: 0.22),
        ),
      ),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _ConstellationPainter(
              progress: _controller.value,
              isDark: isDark,
            ),
            child: Center(
              child: Container(
                width: 74,
                height: 74,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.emberGlow,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.ember.withValues(alpha: 0.45),
                      blurRadius: 28,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.bolt_rounded,
                  size: 36,
                  color: Color(0xFF1A0E0A),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ConstellationPainter extends CustomPainter {
  _ConstellationPainter({required this.progress, required this.isDark});

  final double progress;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final maxRadius = size.shortestSide * 0.44;
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    for (var i = 1; i <= 3; i++) {
      final radius = maxRadius * (i / 3);
      final alpha = isDark ? 0.18 : 0.22;
      ringPaint.color = AppColors.marigold.withValues(alpha: alpha / i + 0.08);
      canvas.drawCircle(center, radius, ringPaint);
    }

    const nodeColors = [
      AppColors.lagoon,
      AppColors.marigold,
      AppColors.berry,
      AppColors.indigo,
    ];
    for (var i = 0; i < nodeColors.length; i++) {
      final orbit = maxRadius * (i.isEven ? 0.68 : 0.94);
      final angle = (progress * 2 * math.pi) + (i * math.pi / 2);
      final point = Offset(
        center.dx + orbit * math.cos(angle),
        center.dy + orbit * math.sin(angle),
      );
      final linePaint = Paint()
        ..color = nodeColors[i].withValues(alpha: 0.28)
        ..strokeWidth = 1.5;
      canvas.drawLine(center, point, linePaint);

      final glowPaint = Paint()..color = nodeColors[i].withValues(alpha: 0.26);
      canvas.drawCircle(point, 14, glowPaint);

      final dotPaint = Paint()..color = nodeColors[i];
      canvas.drawCircle(point, 7.5, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ConstellationPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isDark != isDark;
}
