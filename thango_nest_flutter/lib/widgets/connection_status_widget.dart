import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/formatters.dart';
import '../providers/core_providers.dart';
import 'live_status_indicator.dart';

/// Displays live Serverpod backend connectivity with optional retry details.
class ConnectionStatusWidget extends ConsumerWidget {
  const ConnectionStatusWidget({
    super.key,
    this.compact = false,
  });

  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(connectionStatusProvider);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final (label, color) = switch (status.phase) {
      ConnectionPhase.checking => ('Connecting', AppColors.connecting),
      ConnectionPhase.connected => (
        status.latencyMs != null
            ? 'Live · ${status.latencyMs}ms'
            : 'Server live',
        AppColors.connected,
      ),
      ConnectionPhase.error => ('Offline', AppColors.disconnected),
    };

    if (compact) {
      return Tooltip(
        message: status.message,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () =>
              ref.read(connectionStatusProvider.notifier).checkConnection(),
          child: LiveStatusIndicator(
            label: label,
            color: color,
            isActive: status.phase != ConnectionPhase.error,
            compact: true,
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              LiveStatusIndicator(
                label: label,
                color: color,
                isActive: status.phase != ConnectionPhase.error,
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: status.isChecking
                    ? null
                    : () => ref
                          .read(connectionStatusProvider.notifier)
                          .checkConnection(),
                icon: status.isChecking
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh_rounded, size: 18),
                label: Text(status.isChecking ? 'Checking' : 'Retry'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            status.message,
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurface),
          ),
          if (status.serverReply != null) ...[
            const SizedBox(height: 8),
            Text(
              'Response: "${status.serverReply}"',
              style: textTheme.bodySmall?.copyWith(color: AppColors.connected),
            ),
          ],
          if (status.serverUrl != null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  Icons.dns_outlined,
                  size: 14,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    status.serverUrl!,
                    style: AppTheme.mono(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: colors.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (status.checkedAt != null)
                  Text(
                    AppFormatters.clockTime(status.checkedAt!),
                    style: AppTheme.mono(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
