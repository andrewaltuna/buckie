import 'package:expense_tracker/common/extension/date_time_extension.dart';
import 'package:flutter/material.dart';

enum DateFilterType {
  none,
  pastWeek,
  pastMonth,
  past3Months,
  pastYear,
  custom;

  String get label => switch (this) {
        none => 'All',
        pastWeek => 'Last 7 days',
        pastMonth => 'Last 30 days',
        past3Months => 'Last 3 months',
        pastYear => 'Last 12 months',
        custom => 'Custom',
      };

  DateTimeRange? get dateRange {
    final currentDate = DateTime.now().dateOnly;

    final start = switch (this) {
      none => null,
      pastWeek => currentDate.subtract(const Duration(days: 7)),
      pastMonth => currentDate.subtract(const Duration(days: 30)),
      past3Months => currentDate.subtract(const Duration(days: 90)),
      pastYear => currentDate.subtract(const Duration(days: 365)),
      custom => currentDate.copyWith(day: 1),
    };

    if (start == null) return null;

    return DateTimeRange(start: start, end: currentDate);
  }

  bool get isCustom => this == custom;
  bool get isNone => this == none;
  bool get isPastWeek => this == pastWeek;
  bool get isPastMonth => this == pastMonth;
  bool get isPast3Months => this == past3Months;
  bool get isPastYear => this == pastYear;
}
