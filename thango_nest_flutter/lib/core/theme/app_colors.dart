import 'package:flutter/material.dart';

/// Signature warm stage-lit color tokens for thango nest.
///
/// Designed for phones held together in a room: rich warm dark stage surfaces
/// paired with warm sand light mode and human, tactile accents.
abstract final class AppColors {
  // Warm brand accents
  static const Color ember = Color(0xFFFF6B4A);
  static const Color marigold = Color(0xFFFFB84D);
  static const Color lagoon = Color(0xFF2CC2B4);
  static const Color berry = Color(0xFFD16B9D);
  static const Color indigo = Color(0xFF7B84FF);

  // Dark stage surfaces
  static const Color darkCanvas = Color(0xFF120F14);
  static const Color darkSurface = Color(0xFF1A161F);
  static const Color darkCard = Color(0xFF231E29);
  static const Color darkOutline = Color(0xFF352E3D);
  static const Color darkTextPrimary = Color(0xFFFBF6EE);
  static const Color darkTextSecondary = Color(0xFFBEB5A8);

  // Warm cream light surfaces
  static const Color lightCanvas = Color(0xFFFAF5EE);
  static const Color lightSurface = Color(0xFFF2EAE0);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightOutline = Color(0xFFE2D7C8);
  static const Color lightTextPrimary = Color(0xFF1D171B);
  static const Color lightTextSecondary = Color(0xFF6B6059);

  // Status tokens
  static const Color connected = Color(0xFF2CC2B4);
  static const Color connecting = Color(0xFFFFB84D);
  static const Color disconnected = Color(0xFFFF6B6B);

  /// Deterministic avatar gradient palette for participant badges.
  static const List<List<Color>> avatarGradients = [
    [ember, marigold],
    [lagoon, indigo],
    [berry, ember],
    [indigo, berry],
    [marigold, lagoon],
  ];

  static const LinearGradient emberGlow = LinearGradient(
    colors: [ember, marigold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
