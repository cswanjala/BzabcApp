import 'package:intl/intl.dart';

class DateTimeUtils {
  static final DateFormat _monthYearFormat = DateFormat("MMMM yyyy");
  static final DateFormat _dayFormat = DateFormat("dd");
  static final DateFormat _monthDayYearFormat = DateFormat("MMM dd, yyyy");
  static final DateFormat _firstDayFormat = DateFormat("MMM dd");
  static final DateFormat _fullDayFormat = DateFormat("EEE MMM dd, yyyy");
  static final DateFormat _apiDayFormat = DateFormat("yyyy-MM-dd");
  static final DateFormat _apiDayReverseFormat = DateFormat("dd-MM-yyyy");
  static final DateFormat _monthDaytimeFormat = DateFormat("MMM dd H:m");
  static final DateFormat _hourMinuteFormat = DateFormat().add_jm();
  static final DateFormat dotDateFormat = DateFormat('dd.MM.yyy');

  static String formatMonthYear(DateTime d) => _monthYearFormat.format(d);
  static String formatDay(DateTime d) => _dayFormat.format(d);
  static String fromatMonthDayYear(DateTime d) => _monthDayYearFormat.format(d);
  static String formatFirstDay(DateTime d) => _firstDayFormat.format(d);
  static String fullDayFormat(DateTime d) => _fullDayFormat.format(d);
  static String apiDayFormat(DateTime d) => _apiDayFormat.format(d);
  static String apiDayReverseFormat(DateTime d) =>
      _apiDayReverseFormat.format(d);
  static String monthDayTimeFormat(DateTime d) => _monthDaytimeFormat.format(d);
  static String hourMinuteFormat(DateTime d) => _hourMinuteFormat.format(d);

  static const List<String> weekdays = [
    "Sun",
    "Mon",
    "Tue",
    "Wed",
    "Thu",
    "Fri",
    "Sat"
  ];

  static int weekOfYear(DateTime date) {
    int dayOfYear = int.parse(DateFormat("D").format(date));
    return ((dayOfYear - date.weekday + 10) / 7).floor();
  }

  /// The list of days in a given month
  static List<DateTime> daysInMonth(DateTime month) {
    var first = firstDayOfMonth(month);
    var daysBefore = first.weekday;
    var firstToDisplay = first.subtract(Duration(days: daysBefore));
    var last = lastDayOfMonth(month);

    var daysAfter = 7 - last.weekday;

    // If the last day is sunday (7) the entire week must be rendered
    if (daysAfter == 0) {
      daysAfter = 7;
    }

    var lastToDisplay = last.add(Duration(days: daysAfter));
    return daysInRange(firstToDisplay, lastToDisplay).toList();
  }

  static bool isFirstDayOfMonth(DateTime day) {
    return isSameDay(firstDayOfMonth(day), day);
  }

  static bool isLastDayOfMonth(DateTime day) {
    return isSameDay(lastDayOfMonth(day), day);
  }

  static DateTime firstDayOfMonth(DateTime month) {
    return DateTime(month.year, month.month);
  }

  static DateTime firstDayOfWeek(DateTime day) {
    /// Handle Daylight Savings by setting hour to 12:00 Noon
    /// rather than the default of Midnight
    day = DateTime.utc(day.year, day.month, day.day, 12);

    /// Weekday is on a 1-7 scale Monday - Sunday,
    /// This Calendar works from Sunday - Monday
    var decreaseNum = day.weekday % 7;
    return day.subtract(Duration(days: decreaseNum));
  }

  static DateTime lastDayOfWeek(DateTime day) {
    /// Handle Daylight Savings by setting hour to 12:00 Noon
    /// rather than the default of Midnight
    day = DateTime.utc(day.year, day.month, day.day, 12);

    /// Weekday is on a 1-7 scale Monday - Sunday,
    /// This Calendar's Week starts on Sunday
    var increaseNum = day.weekday % 7;
    return day.add(Duration(days: 7 - increaseNum));
  }

  /// The last day of a given month
  static DateTime lastDayOfMonth(DateTime month) {
    var beginningNextMonth = (month.month < 12)
        ? DateTime(month.year, month.month + 1, 1)
        : DateTime(month.year + 1, 1, 1);
    return beginningNextMonth.subtract(const Duration(days: 1));
  }

  /// Returns a [DateTime] for each day the given range.
  ///
  /// [start] inclusive
  /// [end] exclusive
  static Iterable<DateTime> daysInRange(DateTime start, DateTime end) sync* {
    var i = start;
    var offset = start.timeZoneOffset;
    while (i.isBefore(end)) {
      yield i;
      i = i.add(const Duration(days: 1));
      var timeZoneDiff = i.timeZoneOffset - offset;
      if (timeZoneDiff.inSeconds != 0) {
        offset = i.timeZoneOffset;
        i = i.subtract(Duration(seconds: timeZoneDiff.inSeconds));
      }
    }
  }

  /// Whether or not two times are on the same day.
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static bool isSameWeek(DateTime a, DateTime b) {
    /// Handle Daylight Savings by setting hour to 12:00 Noon
    /// rather than the default of Midnight
    a = DateTime.utc(a.year, a.month, a.day);
    b = DateTime.utc(b.year, b.month, b.day);

    var diff = a.toUtc().difference(b.toUtc()).inDays;
    if (diff.abs() >= 7) {
      return false;
    }

    var min = a.isBefore(b) ? a : b;
    var max = a.isBefore(b) ? b : a;
    var result = max.weekday % 7 - min.weekday % 7 >= 0;
    return result;
  }

  static DateTime previousMonth(DateTime m) {
    var year = m.year;
    var month = m.month;
    if (month == 1) {
      year--;
      month = 12;
    } else {
      month--;
    }
    return DateTime(year, month);
  }

  static DateTime nextMonth(DateTime m) {
    var year = m.year;
    var month = m.month;

    if (month == 12) {
      year++;
      month = 1;
    } else {
      month++;
    }
    return DateTime(year, month);
  }

  static DateTime previousWeek(DateTime w) {
    return w.subtract(const Duration(days: 7));
  }

  static DateTime nextWeek(DateTime w) {
    return w.add(const Duration(days: 7));
  }

  static String currentMonth = DateFormat.M().format(DateTime.now().toUtc());

  static String currentYear = DateFormat.y().format(DateTime.now().toUtc());

  static String currentday = DateFormat.d().format(DateTime.now().toUtc());

  static String hour = DateFormat.H().format(DateTime.now().toUtc());

  static String minute = DateFormat.m().format(DateTime.now().toUtc());

  static String second = DateFormat.s().format(DateTime.now().toUtc());

  static int timestamp = DateTime.now().toUtc().millisecondsSinceEpoch;

  static DateTime currentDayDateTime = DateTime(
      int.parse(currentYear), int.parse(currentMonth), int.parse(currentday));

  static int todayUtcTimestamp = DateTime.utc(int.parse(currentYear),
          int.parse(currentMonth), int.parse(currentday))
      .millisecondsSinceEpoch;
}
