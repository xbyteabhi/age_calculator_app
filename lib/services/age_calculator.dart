import '../models/age_result.dart';

class AgeCalculator {
  static AgeResult calculate(DateTime birthDate) {
    DateTime now = DateTime.now();

    int y = now.year - birthDate.year;
    int m = now.month - birthDate.month;
    int d = now.day - birthDate.day;

    if (d < 0) {
      m--;

      DateTime previousMonth = DateTime(now.year, now.month, 0);

      d += previousMonth.day;
    }

    if (m < 0) {
      y--;
      m += 12;
    }

    Duration difference = now.difference(birthDate);

    return AgeResult(
      years: y,
      months: m,
      days: d,
      totalDays: difference.inDays,
      totalWeeks: difference.inDays ~/ 7,
      totalMonths: y * 12 + m,
      totalHours: difference.inHours,
      totalMinutes: difference.inMinutes,
      totalSeconds: difference.inSeconds,
    );
  }
}
