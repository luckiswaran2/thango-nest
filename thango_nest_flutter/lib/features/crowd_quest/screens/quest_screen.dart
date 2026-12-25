import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thango_nest_client/thango_nest_client.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widgets/live_status_indicator.dart';
import '../../rooms/providers/room_provider.dart';
import '../providers/quest_provider.dart';

/// Privacy-enforced CrowdQuest (One-Secret-Per-Phone) screen.
class QuestScreen extends ConsumerStatefulWidget {
  const QuestScreen({super.key});

  @override
  ConsumerState<QuestScreen> createState() => _QuestScreenState();
}

class _QuestScreenState extends ConsumerState<QuestScreen> {
  final _guessController = TextEditingController();
  bool _peekClue = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(questControllerProvider.notifier).connect(),
    );
  }

  @override
  void dispose() {
    _guessController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final roomState = ref.watch(roomControllerProvider);
    final questState = ref.watch(questControllerProvider);
    final snap = questState.snapshot;
    final textTheme = Theme.of(context).textTheme;

    if (snap == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('CrowdQuest')),
        body: Center(
          child: questState.error != null
              ? Text(questState.error!)
              : const CircularProgressIndicator(),
        ),
      );
    }

    final isRevealed =
        snap.isSolved ||
        snap.status == ActivityStatus.revealed ||
        snap.status == ActivityStatus.ended;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CrowdQuest'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: LiveStatusIndicator(
              label: isRevealed
                  ? (snap.isSolved ? 'Solved!' : 'Revealed')
                  : '${snap.guessesRemaining} guesses left',
              color: snap.isSolved ? AppColors.connected : AppColors.indigo,
              compact: true,
            ),
          ),
          if (roomState.isHost)
            TextButton(
              onPressed: () async {
                await ref.read(questControllerProvider.notifier).endQuest();
                if (context.mounted) Navigator.of(context).pop();
              },
              child: const Text('End'),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (questState.error != null) ...[
                  Text(
                    questState.error!,
                    style: const TextStyle(color: AppColors.disconnected),
                  ),
                  const SizedBox(height: 10),
                ],
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          snap.mysteryTitle,
                          style: textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          snap.mysteryDescription,
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (!roomState.isSpectator)
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(24),
                      onTap: () => setState(() => _peekClue = !_peekClue),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _peekClue
                                      ? Icons.visibility_rounded
                                      : Icons.lock_rounded,
                                  color: AppColors.indigo,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _peekClue
                                      ? 'YOUR SECRET CLUE (Tap to hide)'
                                      : 'Tap to reveal YOUR secret clue',
                                  style: textTheme.titleMedium?.copyWith(
                                    color: AppColors.indigo,
                                  ),
                                ),
                              ],
                            ),
                            if (_peekClue) ...[
                              const SizedBox(height: 14),
                              if (questState.myClues.isEmpty)
                                const Text(
                                  'All clues are distributed. Collaborate with your group!',
                                )
                              else
                                for (final clue in questState.myClues)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 6,
                                    ),
                                    child: Text(
                                      'Clue #${clue.clueOrder}: ${clue.clueContent}',
                                      style: textTheme.bodyLarge,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                if (!isRevealed && !roomState.isSpectator)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _guessController,
                              decoration: const InputDecoration(
                                labelText: 'Submit your group guess',
                                hintText: 'Discuss in person first!',
                              ),
                              onSubmitted: (v) async {
                                await ref
                                    .read(questControllerProvider.notifier)
                                    .submitGuess(v);
                                _guessController.clear();
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          FilledButton(
                            onPressed: () async {
                              await ref
                                  .read(questControllerProvider.notifier)
                                  .submitGuess(_guessController.text);
                              _guessController.clear();
                            },
                            child: const Text('Guess'),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (isRevealed) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            snap.isSolved
                                ? 'Mystery Solved!'
                                : 'Answer Revealed',
                            style: textTheme.titleLarge?.copyWith(
                              color: AppColors.connected,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Answer: ${snap.revealedAnswer ?? ""}',
                            style: textTheme.headlineMedium,
                          ),
                          const Divider(height: 24),
                          for (final c in snap.revealedClues)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                'Clue #${c.clueOrder}: ${c.clueContent}',
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ] else if (roomState.isHost) ...[
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => ref
                        .read(questControllerProvider.notifier)
                        .revealAnswer(),
                    icon: const Icon(Icons.visibility_rounded),
                    label: const Text('Reveal Answer & All Clues'),
                  ),
                ],
                if (snap.guesses.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Recent Guesses', style: textTheme.titleMedium),
                          const SizedBox(height: 8),
                          for (final g in snap.guesses)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Row(
                                children: [
                                  Icon(
                                    g.isCorrect
                                        ? Icons.check_circle_rounded
                                        : Icons.cancel_rounded,
                                    size: 18,
                                    color: g.isCorrect
                                        ? AppColors.connected
                                        : AppColors.disconnected,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(g.submittedAnswer),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (roomState.isHost) ...[
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        label: const Text('The Midnight Signal'),
                        onPressed: () => ref
                            .read(questControllerProvider.notifier)
                            .startQuest(templateId: 'midnight_lighthouse'),
                      ),
                      ActionChip(
                        label: const Text('The Missing Vinyl'),
                        onPressed: () => ref
                            .read(questControllerProvider.notifier)
                            .startQuest(templateId: 'missing_vinyl'),
                      ),
                      ActionChip(
                        label: const Text('The Festival Vault'),
                        onPressed: () => ref
                            .read(questControllerProvider.notifier)
                            .startQuest(templateId: 'secret_passcode'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
