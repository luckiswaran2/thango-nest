import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../providers/core_providers.dart';
import '../providers/room_provider.dart';
import 'room_lobby_screen.dart';

/// Host screen to create a new synchronized room.
class CreateRoomScreen extends ConsumerStatefulWidget {
  const CreateRoomScreen({super.key});

  @override
  ConsumerState<CreateRoomScreen> createState() => _CreateRoomScreenState();
}

class _CreateRoomScreenState extends ConsumerState<CreateRoomScreen> {
  final _roomNameController = TextEditingController(text: 'Together Session');
  final _nicknameController = TextEditingController();
  bool _prefilled = false;

  @override
  void dispose() {
    _roomNameController.dispose();
    _nicknameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final success = await ref
        .read(roomControllerProvider.notifier)
        .createRoom(
          roomName: _roomNameController.text,
          hostNickname: _nicknameController.text.trim().isEmpty
              ? 'Host'
              : _nicknameController.text.trim(),
        );
    if (!mounted || !success) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const RoomLobbyScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final roomState = ref.watch(roomControllerProvider);
    final savedName = ref.watch(displayNameProvider);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (!_prefilled && savedName.isNotEmpty) {
      _nicknameController.text = savedName;
      _prefilled = true;
    }

    if (roomState.inRoom && !roomState.isEnded) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'You are already in ${roomState.room!.roomName}',
                      style: textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const RoomLobbyScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.meeting_room_rounded),
                      label: const Text('Return to Room Lobby'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.emberGlow,
                      ),
                      child: const Icon(
                        Icons.add_rounded,
                        color: Color(0xFF1A0E0A),
                        size: 32,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Create a Room',
                    style: textTheme.headlineLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Generate a live join code & QR code and lead the room.',
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 22),
                  TextField(
                    controller: _roomNameController,
                    maxLength: 40,
                    decoration: const InputDecoration(
                      labelText: 'Room name',
                      hintText: 'e.g. Friday Jam, CS-101 Workshop',
                      counterText: '',
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _nicknameController,
                    maxLength: 24,
                    decoration: const InputDecoration(
                      labelText: 'Your host nickname',
                      hintText: 'e.g. Maya',
                      counterText: '',
                    ),
                    onSubmitted: (_) => _submit(),
                  ),
                  if (roomState.error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      roomState.error!,
                      style: textTheme.bodySmall?.copyWith(color: colors.error),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: roomState.isLoading ? null : _submit,
                    icon: roomState.isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.rocket_launch_rounded),
                    label: Text(
                      roomState.isLoading ? 'Creating...' : 'Create Live Room',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
