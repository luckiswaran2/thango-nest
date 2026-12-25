import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widgets/live_status_indicator.dart';

/// Clean Phase 2 preview screen for creating and hosting a room.
class CreateRoomPlaceholderScreen extends ConsumerWidget {
  const CreateRoomPlaceholderScreen({super.key});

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
                color: AppColors.ember.withValues(alpha: 0.35),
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
                    gradient: AppColors.emberGlow,
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Color(0xFF1A0E0A),
                    size: 34,
                  ),
                ),
                const SizedBox(height: 18),
                const LiveStatusIndicator(
                  label: 'Coming in Phase 2',
                  color: AppColors.ember,
                  isActive: false,
                  compact: true,
                ),
                const SizedBox(height: 14),
                Text(
                  'Create a Room',
                  style: textTheme.headlineLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Host a shared session with a unique join code, scannable QR code, live participant grid, and real-time activity controls.',
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 18),
                Text(
                  'Once you approve Phase 2, we will add the Room, Participant, and RoomSnapshot models, migration, streaming endpoint, and host lobby.',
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
