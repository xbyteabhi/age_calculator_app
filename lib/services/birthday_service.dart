class BirthdayService {
  /// Returns:
  /// - "Today 🎉" if today is the birthday
  /// - "125 Days" otherwise
  static String getNextBirthday(DateTime birthDate) {
    final now = DateTime.now();

    // Ignore time completely
    final today = DateTime(now.year, now.month, now.day);

    DateTime nextBirthday = DateTime(
      today.year,
      birthDate.month,
      birthDate.day,
    );

    // Birthday already passed this year
    if (nextBirthday.isBefore(today)) {
      nextBirthday = DateTime(today.year + 1, birthDate.month, birthDate.day);
    }

    final difference = nextBirthday.difference(now);
    final days = difference.inDays;

    if (days == 0) {
      final hours = difference.inHours % 24;
      final minutes = difference.inMinutes % 60;
      return "Today 🎉 in $hours Hrs $minutes Mins";
    }

    if (days == 1) {
      final hours = difference.inHours % 24;
      final minutes = difference.inMinutes % 60;

      return "1 Day $hours Hours $minutes Minutes";
    }

    return "$days Days";
  }
}
