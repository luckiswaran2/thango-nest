import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../providers/core_providers.dart';
import '../../../widgets/activity_card.dart';
import '../../rooms/providers/room_provider.dart';
import '../../rooms/screens/room_lobby_screen.dart';

/// Displays all six collaborative experiences across upcoming build phases.
class ActivitiesScreen extends ConsumerWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final isWide = MediaQuery.sizeOf(context).width >= 820;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: isWide ? 40 : 20, vertical: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Experiences', style: textTheme.displayMedium),
              const SizedBox(height: 8),
              Text(
                'Every activity runs over Serverpod streams with PostgreSQL persistence. We build and verify one feature at a time.',
                style: textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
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
                      for (final activity in kActivitiesCatalog)
                        SizedBox(
                          width: itemWidth,
                          child: ActivityCard(
                            activity: activity,
                            onTap: () {
                              final inRoom = ref
                                  .read(roomControllerProvider)
                                  .inRoom;
                              if (inRoom) {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const RoomLobbyScreen(),
                                  ),
                                );
                              } else {
                                ref
                                    .read(selectedDestinationProvider.notifier)
                                    .select(AppDestination.createRoom);
                              }
                            },
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
