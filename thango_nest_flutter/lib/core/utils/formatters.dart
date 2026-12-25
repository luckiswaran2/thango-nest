/// Small formatting helpers shared across thango nest screens and widgets.
abstract final class AppFormatters {
  /// Returns up to 2 uppercase initials for a participant nickname.
  static String initials(String nickname) {
    final trimmed = nickname.trim();
    if (trimmed.isEmpty) return '?';
    final parts = trimmed
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length.clamp(1, 2))
          .toUpperCase();
    }
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  /// Normalizes a user-typed room code to uppercase alphanumeric characters.
  static String normalizeRoomCode(String raw) {
    return raw.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
  }

  /// Formats a [DateTime] as local `HH:MM:SS`.
  static String clockTime(DateTime dt) {
    final local = dt.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    final ss = local.second.toString().padLeft(2, '0');
    return '$hh:$mm:$ss';
  }
}
