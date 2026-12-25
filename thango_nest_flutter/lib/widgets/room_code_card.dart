import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';

/// Displays a formatted short room join code with one-tap copy support.
class RoomCodeCard extends StatelessWidget {
  const RoomCodeCard({
    super.key,
    required this.roomCode,
    this.roomName,
    this.caption = 'Share this code to join the room',
  });

  final String roomCode;
  final String? roomName;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.ember.withValues(alpha: 0.16),
            colors.surfaceContainer,
          ],
        ),
        border: Border.all(
          color: AppColors.ember.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        children: [
          if (roomName != null && roomName!.trim().isNotEmpty) ...[
            Text(
              roomName!.trim(),
              style: textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
          ],
          Text(caption, style: textTheme.bodyMedium),
          const SizedBox(height: 12),
          SelectableText(
            roomCode,
            style: AppTheme.mono(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: colors.onSurface,
              letterSpacing: 6,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: roomCode));
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Room code copied')),
              );
            },
            icon: const Icon(Icons.copy_rounded, size: 18),
            label: const Text('Copy code'),
          ),
        ],
      ),
    );
  }
}
