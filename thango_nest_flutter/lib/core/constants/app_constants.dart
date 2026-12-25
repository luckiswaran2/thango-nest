import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Core brand and phase metadata constants for thango nest.
abstract final class AppConstants {
  static const String appName = 'thango nest';
  static const String tagline = 'Here, Together.';
  static const String fullTagline = 'Here, Together. One Room. One Experience.';
  static const String heroHeadline =
      'Your room. Your people.\nOne shared experience.';
  static const String heroSubtitle =
      'Turn every phone in the room into one synchronized instrument — no chat clutter, just live shared moments.';
  static const int roomCodeLength = 6;
  static const Duration connectionTimeout = Duration(seconds: 6);
}

/// Static descriptor for each planned collaborative experience.
@immutable
class ActivityDefinition {
  const ActivityDefinition({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.phaseLabel,
    required this.playerRange,
    required this.icon,
    required this.accentColor,
    required this.secondaryColor,
    required this.isAvailable,
  });

  final String id;
  final String title;
  final String subtitle;
  final String phaseLabel;
  final String playerRange;
  final IconData icon;
  final Color accentColor;
  final Color secondaryColor;
  final bool isAvailable;
}

/// Catalog of all thango nest experiences across build phases.
const List<ActivityDefinition> kActivitiesCatalog = [
  ActivityDefinition(
    id: 'rooms',
    title: 'Rooms & Lobby',
    subtitle: 'Create a live room, share a QR code, and bring everyone in.',
    phaseLabel: 'Live',
    playerRange: '2–100+ phones',
    icon: Icons.meeting_room_rounded,
    accentColor: AppColors.lagoon,
    secondaryColor: AppColors.marigold,
    isAvailable: true,
  ),
  ActivityDefinition(
    id: 'pass_the_spark',
    title: 'Pass-the-Spark',
    subtitle:
        'Send a glowing spark across screen edges from one phone to another.',
    phaseLabel: 'Live',
    playerRange: '2–30 phones',
    icon: Icons.bolt_rounded,
    accentColor: AppColors.ember,
    secondaryColor: AppColors.marigold,
    isAvailable: true,
  ),
  ActivityDefinition(
    id: 'together_draw',
    title: 'Blind-Canvas',
    subtitle:
        'Each phone draws one secret section. Host reveals the masterpiece.',
    phaseLabel: 'Live',
    playerRange: '2–16 phones',
    icon: Icons.brush_rounded,
    accentColor: AppColors.berry,
    secondaryColor: AppColors.ember,
    isAvailable: true,
  ),
  ActivityDefinition(
    id: 'concert_mode',
    title: 'Concert Mode',
    subtitle:
        'Synchronize smooth, beat-timed light waves across the entire room.',
    phaseLabel: 'Live',
    playerRange: '2–500+ phones',
    icon: Icons.waves_rounded,
    accentColor: AppColors.marigold,
    secondaryColor: AppColors.ember,
    isAvailable: true,
  ),
  ActivityDefinition(
    id: 'tug_of_war',
    title: 'Live Tug-of-War',
    subtitle: 'Two teams pull one physics-driven rope with real-time momentum.',
    phaseLabel: 'Live',
    playerRange: '2–100+ phones',
    icon: Icons.swap_horiz_rounded,
    accentColor: AppColors.lagoon,
    secondaryColor: AppColors.indigo,
    isAvailable: true,
  ),
  ActivityDefinition(
    id: 'crowd_quest',
    title: 'CrowdQuest',
    subtitle: 'One secret clue per phone. Talk in person to crack the mystery.',
    phaseLabel: 'Live',
    playerRange: '3–30 phones',
    icon: Icons.key_rounded,
    accentColor: AppColors.indigo,
    secondaryColor: AppColors.berry,
    isAvailable: true,
  ),
];
