/// Pure date and time formatting helpers for weather timestamps.
abstract final class DateTimeFormatter {
  static const List<String> _weekdays = <String>[
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  static const List<String> _months = <String>[
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// Formats `THU, DEC 17 · UPDATED 21:30` for the hero card header.
  static String formatHeroTimestamp(DateTime dateTime) {
    final local = dateTime.toLocal();
    final wd = _weekdays[local.weekday - 1].toUpperCase();
    final mon = _months[local.month - 1].toUpperCase();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$wd, $mon ${local.day} · UPDATED $hh:$mm';
  }

  /// Formats `HH:mm` (e.g., `22:00`, `06:58`).
  static String formatTime24(DateTime dateTime) {
    final hh = dateTime.hour.toString().padLeft(2, '0');
    final mm = dateTime.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  /// Formats weekday short name (or `"Today"` when matching [reference]).
  static String formatDayLabel(DateTime date, DateTime reference) {
    if (date.year == reference.year &&
        date.month == reference.month &&
        date.day == reference.day) {
      return 'Today';
    }
    return _weekdays[date.weekday - 1];
  }

  /// Formats relative age for the offline banner (e.g., `"Updated 18m ago"`).
  static String formatRelativeAge(DateTime fetchedAt, DateTime now) {
    final diff = now.difference(fetchedAt);
    if (diff.inMinutes < 1) return 'Updated just now';
    if (diff.inMinutes < 60) return 'Updated ${diff.inMinutes}m ago';
    if (diff.inHours < 24) return 'Updated ${diff.inHours}h ago';
    return 'Updated ${diff.inDays}d ago';
  }
}
