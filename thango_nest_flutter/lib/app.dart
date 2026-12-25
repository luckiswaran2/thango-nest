import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_constants.dart';
import 'core/navigation/app_nav.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/activities/screens/activities_screen.dart';
import 'features/home/screens/home_screen.dart';
import 'features/rooms/screens/create_room_screen.dart';
import 'features/rooms/screens/join_room_screen.dart';
import 'features/settings/screens/settings_screen.dart';
import 'providers/core_providers.dart';
import 'widgets/connection_status_widget.dart';

/// Root widget for thango nest.
class ThangoNestApp extends ConsumerWidget {
  const ThangoNestApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      home: const _MainShell(),
    );
  }
}

class _MainShell extends ConsumerWidget {
  const _MainShell();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(selectedDestinationProvider);
    final isWide = MediaQuery.sizeOf(context).width >= 820;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    const screens = [
      HomeScreen(),
      JoinRoomScreen(),
      CreateRoomScreen(),
      ActivitiesScreen(),
      SettingsScreen(),
    ];

    final body = DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(-0.85, -0.9),
          radius: 1.3,
          colors: [
            AppColors.ember.withValues(alpha: isDark ? 0.14 : 0.10),
            colors.surface,
          ],
        ),
      ),
      child: SafeArea(
        child: IndexedStack(
          index: active.index,
          children: screens,
        ),
      ),
    );

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: active.index,
              onDestinationSelected: (index) {
                ref
                    .read(selectedDestinationProvider.notifier)
                    .select(AppDestination.values[index]);
              },
              labelType: NavigationRailLabelType.all,
              leading: Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 20),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: AppColors.emberGlow,
                  ),
                  child: const Icon(
                    Icons.bolt_rounded,
                    color: Color(0xFF1A0E0A),
                  ),
                ),
              ),
              trailing: const Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 18),
                    child: ConnectionStatusWidget(compact: true),
                  ),
                ),
              ),
              destinations: [
                for (final dest in AppDestination.values)
                  NavigationRailDestination(
                    icon: Icon(dest.icon),
                    selectedIcon: Icon(dest.selectedIcon),
                    label: Text(dest.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: body),
          ],
        ),
      );
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: active.index,
        onDestinationSelected: (index) {
          ref
              .read(selectedDestinationProvider.notifier)
              .select(AppDestination.values[index]);
        },
        destinations: [
          for (final dest in AppDestination.values)
            NavigationDestination(
              icon: Icon(dest.icon),
              selectedIcon: Icon(dest.selectedIcon),
              label: dest.label,
            ),
        ],
      ),
    );
  }
}
