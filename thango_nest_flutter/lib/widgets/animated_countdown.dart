import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// Smooth scale-and-fade countdown display for synchronized room starts.
class AnimatedCountdown extends StatelessWidget {
  const AnimatedCountdown({
    super.key,
    required this.value,
    this.label,
    this.color = AppColors.marigold,
  });

  final String value;
  final String? label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.72, end: 1.0).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutBack,
                  ),
                ),
                child: child,
              ),
            );
          },
          child: Text(
            value,
            key: ValueKey<String>(value),
            style: textTheme.displayLarge?.copyWith(
              fontSize: 72,
              color: color,
              height: 1.0,
            ),
          ),
        ),
        if (label != null) ...[
          const SizedBox(height: 8),
          Text(label!, style: textTheme.bodyMedium),
        ],
      ],
    );
  }
}
