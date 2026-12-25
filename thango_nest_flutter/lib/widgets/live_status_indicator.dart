import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// Smooth, flash-free pulsing indicator for live rooms and backend status.
class LiveStatusIndicator extends StatefulWidget {
  const LiveStatusIndicator({
    super.key,
    required this.label,
    this.color = AppColors.connected,
    this.isActive = true,
    this.compact = false,
  });

  final String label;
  final Color color;
  final bool isActive;
  final bool compact;

  @override
  State<LiveStatusIndicator> createState() => _LiveStatusIndicatorState();
}

class _LiveStatusIndicatorState extends State<LiveStatusIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  @override
  void initState() {
    super.initState();
    if (widget.isActive) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant LiveStatusIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.isActive && _controller.isAnimating) {
      _controller.stop();
      _controller.value = 0.4;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: widget.compact ? 10 : 12,
        vertical: widget.compact ? 5 : 6,
      ),
      decoration: BoxDecoration(
        color: widget.color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: widget.color.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final pulse = widget.isActive ? _controller.value : 0.0;
              return Container(
                width: widget.compact ? 7 : 8,
                height: widget.compact ? 7 : 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color,
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withValues(alpha: 0.35 + pulse * 0.4),
                      blurRadius: 6 + pulse * 6,
                      spreadRadius: pulse * 1.6,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 8),
          Text(
            widget.label,
            style: textTheme.labelMedium?.copyWith(
              color: widget.color,
              fontWeight: FontWeight.w700,
              fontSize: widget.compact ? 11 : 12,
            ),
          ),
        ],
      ),
    );
  }
}
