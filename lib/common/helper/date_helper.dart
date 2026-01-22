class DateHelper {
  const DateHelper._();

  static int daysInMonth(int year, int month) {
    final firstDayOfNextMonth =
        (month < 12) ? DateTime(year, month + 1, 1) : DateTime(year + 1, 1, 1);
    final lastDayOfCurrentMonth =
        firstDayOfNextMonth.subtract(const Duration(days: 1));

    return lastDayOfCurrentMonth.day;
  }

  static bool isCurrentMonth(DateTime date, {DateTime? compareTo}) {
    compareTo ??= DateTime.now();
    return date.month + date.year == compareTo.month + compareTo.year;
  }

  static bool isPreviousMonth(DateTime date, {DateTime? compareTo}) {
    compareTo ??= DateTime.now();
    return date.month + date.year < compareTo.month + compareTo.year;
  }
}
