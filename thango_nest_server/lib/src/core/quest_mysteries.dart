/// Curated built-in mysteries for Live CrowdQuest (One-Secret-Per-Phone).
class MysteryTemplate {
  const MysteryTemplate({
    required this.id,
    required this.title,
    required this.description,
    required this.answer,
    required this.clues,
  });

  final String id;
  final String title;
  final String description;
  final String answer;
  final List<String> clues;
}

const List<MysteryTemplate> kBuiltInMysteries = [
  MysteryTemplate(
    id: 'midnight_lighthouse',
    title: 'The Midnight Signal',
    description:
        'A golden beacon flashed once above the harbor last night. Combine every clue in the room to identify WHO triggered the signal.',
    answer: 'Maya',
    clues: [
      'The person who triggered the signal was wearing a yellow raincoat.',
      'Only three people had the rooftop key: Arun, Maya, and Leo.',
      'Arun was hosting the acoustic jam downstairs when the flash happened.',
      'Leo left his green umbrella and coat on the cafe bench outside.',
      'The harbor log notes: "The keeper spotted a yellow raincoat near the ladder."',
      'Maya borrowed her brother’s yellow raincoat before walking up the hill.',
    ],
  ),
  MysteryTemplate(
    id: 'missing_vinyl',
    title: 'The Missing Vinyl',
    description:
        'The opening-night concert record vanished from the DJ booth. Talk together to figure out WHERE it is hidden.',
    answer: 'piano',
    clues: [
      'The record sleeve was found empty beside a stack of sheet music.',
      'Nobody left the main hall between 7:00 PM and 7:15 PM.',
      'The storage closet was locked and its key never left the host’s lanyard.',
      'A witness heard a soft wooden lid close near the left corner of the stage.',
      'There are only two wooden lids on stage: the drum case and the piano.',
      'The drum case is completely full of cables and microphones.',
    ],
  ),
  MysteryTemplate(
    id: 'secret_passcode',
    title: 'The Festival Vault',
    description:
        'The trophy vault unlocks with a single 4-digit code. Put everyone’s secret clue together in order to crack it.',
    answer: '4729',
    clues: [
      'The first digit is equal to the sides on a square.',
      'The second digit is the luckiest odd number less than 9 and greater than 5.',
      'The third digit is the only even prime number.',
      'The fourth digit is 5 more than the first digit.',
      'Check sum: all four digits added together equal 22.',
      'No digit repeats in the vault code.',
    ],
  ),
];
