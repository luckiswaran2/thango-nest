import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../providers/core_providers.dart';
import '../../../widgets/connection_status_widget.dart';
import '../../../widgets/participant_avatar.dart';

/// Profile, theme, and Serverpod connection diagnostics screen.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _nameController = TextEditingController();
  bool _initialized = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final savedName = ref.watch(displayNameProvider);
    final themeMode = ref.watch(themeModeProvider);
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final isWide = MediaQuery.sizeOf(context).width >= 820;

    if (!_initialized && savedName.isNotEmpty) {
      _nameController.text = savedName;
      _initialized = true;
    }

    final previewName = savedName.isEmpty ? 'Guest' : savedName;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: isWide ? 40 : 20, vertical: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Profile & Settings', style: textTheme.displayMedium),
              const SizedBox(height: 6),
              Text(
                'Set your nickname for upcoming rooms and verify your Serverpod link.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ParticipantAvatar(
                            nickname: previewName,
                            size: 56,
                            isConnected: ref
                                .watch(connectionStatusProvider)
                                .isConnected,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  previewName,
                                  style: textTheme.titleLarge,
                                ),
                                Text(
                                  'Anonymous room nickname (saved on device)',
                                  style: textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _nameController,
                              maxLength: 24,
                              decoration: const InputDecoration(
                                labelText: 'Your nickname',
                                hintText: 'e.g. Karthik, Maya, Sam',
                                counterText: '',
                              ),
                              onSubmitted: (value) {
                                ref
                                    .read(displayNameProvider.notifier)
                                    .save(value);
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          FilledButton(
                            onPressed: () {
                              ref
                                  .read(displayNameProvider.notifier)
                                  .save(_nameController.text);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Nickname saved'),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: const Text('Save'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Appearance', style: textTheme.titleLarge),
                      const SizedBox(height: 6),
                      Text(
                        'Dark Stage looks great in dim rooms and concerts; Light Room suits bright classrooms.',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.dark,
                            icon: Icon(Icons.dark_mode_rounded, size: 18),
                            label: Text('Dark Stage'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.light,
                            icon: Icon(Icons.light_mode_rounded, size: 18),
                            label: Text('Light Room'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.system,
                            icon: Icon(Icons.brightness_auto_rounded, size: 18),
                            label: Text('System'),
                          ),
                        ],
                        selected: {themeMode},
                        onSelectionChanged: (selection) {
                          ref
                              .read(themeModeProvider.notifier)
                              .setMode(selection.first);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text('Backend Connection', style: textTheme.titleLarge),
              const SizedBox(height: 10),
              const ConnectionStatusWidget(),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: () {
                    final probeName = _nameController.text.trim().isNotEmpty
                        ? _nameController.text.trim()
                        : AppConstants.appName;
                    ref
                        .read(connectionStatusProvider.notifier)
                        .checkConnection(probeName: probeName);
                  },
                  icon: const Icon(Icons.radar_rounded, size: 18),
                  label: const Text('Test greeting endpoint'),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                '${AppConstants.appName} · ${AppConstants.fullTagline}',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Serverpod 4.2.0 · Flutter + Riverpod · PostgreSQL',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.marigold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
