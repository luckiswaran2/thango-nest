import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';

/// Tactile card showcasing a thango nest collaborative activity.
class ActivityCard extends StatefulWidget {
  const ActivityCard({
    super.key,
    required this.activity,
    this.onTap,
  });

  final ActivityDefinition activity;
  final VoidCallback? onTap;

  @override
  State<ActivityCard> createState() => _ActivityCardState();
}

class _ActivityCardState extends State<ActivityCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final activity = widget.activity;
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOutCubic,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                activity.accentColor.withValues(alpha: isDark ? 0.19 : 0.14),
                colors.surfaceContainer,
              ],
            ),
            border: Border.all(
              color: activity.accentColor.withValues(
                alpha: isDark ? 0.34 : 0.28,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          activity.accentColor,
                          activity.secondaryColor,
                        ],
                      ),
                    ),
                    child: Icon(
                      activity.icon,
                      color: const Color(0xFF150E12),
                      size: 24,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: activity.isAvailable
                          ? activity.accentColor.withValues(alpha: 0.2)
                          : colors.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      activity.isAvailable ? 'READY' : activity.phaseLabel,
                      style: textTheme.labelMedium?.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: activity.isAvailable
                            ? activity.accentColor
                            : colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(activity.title, style: textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                activity.subtitle,
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(
                    Icons.groups_rounded,
                    size: 16,
                    color: activity.accentColor,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    activity.playerRange,
                    style: textTheme.labelMedium?.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    activity.isAvailable
                        ? Icons.arrow_forward_rounded
                        : Icons.schedule_rounded,
                    size: 16,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
