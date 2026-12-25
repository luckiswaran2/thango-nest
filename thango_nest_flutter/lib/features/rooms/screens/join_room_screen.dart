import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../providers/core_providers.dart';
import '../providers/room_provider.dart';
import 'qr_scanner_screen.dart';
import 'room_lobby_screen.dart';

/// Player & Spectator screen to join a room via code or QR scan.
class JoinRoomScreen extends ConsumerStatefulWidget {
  const JoinRoomScreen({super.key});

  @override
  ConsumerState<JoinRoomScreen> createState() => _JoinRoomScreenState();
}

class _JoinRoomScreenState extends ConsumerState<JoinRoomScreen> {
  final _codeController = TextEditingController();
  final _nicknameController = TextEditingController();
  bool _asSpectator = false;
  bool _prefilled = false;

  @override
  void dispose() {
    _codeController.dispose();
    _nicknameController.dispose();
    super.dispose();
  }

  Future<void> _scanQr() async {
    final scanned = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(builder: (_) => const QRScannerScreen()),
    );
    if (scanned != null && mounted) {
      setState(() => _codeController.text = scanned);
    }
  }

  Future<void> _submit() async {
    final code = AppFormatters.normalizeRoomCode(_codeController.text);
    final success = await ref
        .read(roomControllerProvider.notifier)
        .joinRoom(
          roomCode: code,
          nickname: _nicknameController.text.trim().isEmpty
              ? (_asSpectator ? 'Viewer' : 'Player')
              : _nicknameController.text.trim(),
          asSpectator: _asSpectator,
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
                      'Connected to ${roomState.room!.roomName}',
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
                      label: const Text('Open Room Lobby'),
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
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.lagoon.withValues(alpha: 0.16),
                      ),
                      child: const Icon(
                        Icons.qr_code_scanner_rounded,
                        color: AppColors.lagoon,
                        size: 32,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Join a Room',
                    style: textTheme.headlineLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Enter the 6-character code or scan the host QR code.',
                    style: textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 22),
                  TextField(
                    controller: _codeController,
                    textCapitalization: TextCapitalization.characters,
                    maxLength: 6,
                    decoration: InputDecoration(
                      labelText: 'Room code',
                      hintText: 'ABC123',
                      counterText: '',
                      suffixIcon: IconButton(
                        tooltip: 'Scan QR Code',
                        onPressed: _scanQr,
                        icon: const Icon(Icons.qr_code_scanner_rounded),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _nicknameController,
                    maxLength: 24,
                    decoration: const InputDecoration(
                      labelText: 'Your nickname',
                      hintText: 'e.g. Karthik',
                      counterText: '',
                    ),
                    onSubmitted: (_) => _submit(),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Join as Spectator (read-only)'),
                    subtitle: const Text(
                      'Watch live synced experiences without sending inputs.',
                    ),
                    value: _asSpectator,
                    onChanged: (v) => setState(() => _asSpectator = v),
                  ),
                  if (roomState.error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      roomState.error!,
                      style: textTheme.bodySmall?.copyWith(color: colors.error),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: roomState.isLoading ? null : _submit,
                    icon: roomState.isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.login_rounded),
                    label: Text(
                      roomState.isLoading ? 'Joining...' : 'Join Room',
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: _scanQr,
                    icon: const Icon(Icons.camera_alt_rounded),
                    label: const Text('Scan QR Code'),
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
