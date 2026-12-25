import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/utils/formatters.dart';

/// Warm gradient avatar representing a participant in a room.
class ParticipantAvatar extends StatelessWidget {
  const ParticipantAvatar({
    super.key,
    required this.nickname,
    this.size = 44,
    this.isHost = false,
    this.isConnected = true,
    this.showLabel = false,
  });

  final String nickname;
  final double size;
  final bool isHost;
  final bool isConnected;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final hash = nickname.codeUnits.fold<int>(0, (sum, c) => sum + c);
    final gradient =
        AppColors.avatarGradients[hash % AppColors.avatarGradients.length];
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final avatar = Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradient,
            ),
            border: Border.all(
              color: isHost ? AppColors.marigold : colors.surface,
              width: isHost ? 2.5 : 1.5,
            ),
          ),
          child: Center(
            child: Text(
              AppFormatters.initials(nickname),
              style: textTheme.titleSmall?.copyWith(
                fontSize: size * 0.34,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF171114),
              ),
            ),
          ),
        ),
        Positioned(
          right: -1,
          bottom: -1,
          child: Container(
            width: size * 0.28,
            height: size * 0.28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isConnected ? AppColors.connected : AppColors.disconnected,
              border: Border.all(color: colors.surface, width: 2),
            ),
          ),
        ),
      ],
    );

    if (!showLabel) return avatar;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        avatar,
        const SizedBox(height: 6),
        SizedBox(
          width: size + 24,
          child: Text(
            nickname,
            style: textTheme.labelMedium?.copyWith(color: colors.onSurface),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
