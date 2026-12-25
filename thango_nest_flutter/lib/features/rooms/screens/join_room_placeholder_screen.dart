import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widgets/live_status_indicator.dart';

/// Clean Phase 2 preview screen for joining a room by code or QR.
class JoinRoomPlaceholderScreen extends ConsumerWidget {
  const JoinRoomPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: colors.surfaceContainer,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: AppColors.lagoon.withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.lagoon.withValues(alpha: 0.16),
                  ),
                  child: const Icon(
                    Icons.qr_code_scanner_rounded,
                    color: AppColors.lagoon,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 18),
                const LiveStatusIndicator(
                  label: 'Coming in Phase 2',
                  color: AppColors.lagoon,
                  isActive: false,
                  compact: true,
                ),
                const SizedBox(height: 14),
                Text(
                  'Join a Room',
                  style: textTheme.headlineLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Enter a 6-character join code or scan the host QR code to enter a live synchronized lobby as a Player or Spectator.',
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 18),
                Text(
                  'Once you approve Phase 2, this screen will connect directly to the Room & Participant Serverpod endpoints and live streams.',
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
