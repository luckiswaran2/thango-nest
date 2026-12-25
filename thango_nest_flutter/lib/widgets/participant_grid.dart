import 'package:flutter/material.dart';

import 'participant_avatar.dart';

/// Minimal UI view model for displaying room members in reusable grids.
@immutable
class ParticipantDisplayItem {
  const ParticipantDisplayItem({
    required this.nickname,
    this.isHost = false,
    this.isConnected = true,
  });

  final String nickname;
  final bool isHost;
  final bool isConnected;
}

/// Responsive wrapping grid of room participants.
class ParticipantGrid extends StatelessWidget {
  const ParticipantGrid({
    super.key,
    required this.participants,
    this.emptyMessage = 'Waiting for people to join...',
  });

  final List<ParticipantDisplayItem> participants;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    if (participants.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text(emptyMessage, style: textTheme.bodyMedium),
        ),
      );
    }

    return Wrap(
      spacing: 14,
      runSpacing: 16,
      alignment: WrapAlignment.start,
      children: [
        for (final participant in participants)
          ParticipantAvatar(
            nickname: participant.nickname,
            isHost: participant.isHost,
            isConnected: participant.isConnected,
            size: 52,
            showLabel: true,
          ),
      ],
    );
  }
}
