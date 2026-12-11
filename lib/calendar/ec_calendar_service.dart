class EthiopianCalendarEvent {
  const EthiopianCalendarEvent({
    required this.nameKey,
    required this.start,
    required this.end,
    required this.isFasting,
  });

  final String nameKey;
  final DateTime start;
  final DateTime end;
  final bool isFasting;
}

class EthiopianCalendarService {
  static int ethiopianYearAt(DateTime date) {
    final normalized = DateTime.utc(date.year, date.month, date.day);
    var year = date.year - 7;
    if (normalized.isBefore(ethiopianNewYear(year))) year--;
    return year;
  }

  static DateTime ethiopianNewYear(int ethiopianYear) {
    final gregorianYear = ethiopianYear + 7;
    final day = ethiopianYear % 4 == 0 ? 12 : 11;
    return DateTime.utc(gregorianYear, 9, day);
  }

  static DateTime ethiopianToGregorian(int year, int month, int day) {
    if (month < 1 || month > 13) {
      throw ArgumentError.value(month, 'month', 'Must be from 1 to 13.');
    }
    final maxDay = month == 13 ? (year % 4 == 3 ? 6 : 5) : 30;
    if (day < 1 || day > maxDay) {
      throw ArgumentError.value(day, 'day', 'Invalid day for Ethiopian month.');
    }
    return ethiopianNewYear(year)
        .add(Duration(days: (month - 1) * 30 + day - 1));
  }

  static DateTime orthodoxEaster(int gregorianYear) {
    final a = gregorianYear % 4;
    final b = gregorianYear % 7;
    final c = gregorianYear % 19;
    final d = (19 * c + 15) % 30;
    final e = (2 * a + 4 * b - d + 34) % 7;
    final value = d + e + 114;
    final month = value ~/ 31;
    final day = value % 31 + 1;
    final julianDate = DateTime.utc(gregorianYear, month, day);
    final calendarOffset = gregorianYear >= 2100 ? 14 : 13;
    return julianDate.add(Duration(days: calendarOffset));
  }

  static List<EthiopianCalendarEvent> eventsForEthiopianYear(int year) {
    final easter = orthodoxEaster(year + 8);
    final pentecost = easter.add(const Duration(days: 49));
    final eventList = <EthiopianCalendarEvent>[
      _fast(
        'nineveh',
        easter.subtract(const Duration(days: 69)),
        easter.subtract(const Duration(days: 67)),
      ),
      _fast(
        'great_fast',
        easter.subtract(const Duration(days: 55)),
        easter.subtract(const Duration(days: 1)),
      ),
      _fast(
        'prophets_fast',
        ethiopianToGregorian(year, 3, 15),
        ethiopianToGregorian(year, 4, 28),
      ),
      _fast(
        'apostles_fast',
        pentecost.add(const Duration(days: 1)),
        ethiopianToGregorian(year, 10, 22),
      ),
      _fast(
        'filseta_fast',
        ethiopianToGregorian(year, 12, 1),
        ethiopianToGregorian(year, 12, 16),
      ),
      _feast('meskel', ethiopianToGregorian(year, 1, 17)),
      _feast('christmas', ethiopianToGregorian(year, 4, 29)),
      _feast('timkat', ethiopianToGregorian(year, 5, 11)),
      _feast('palm_sunday', easter.subtract(const Duration(days: 7))),
      _feast('good_friday', easter.subtract(const Duration(days: 2))),
      _feast('fasika', easter),
      _feast('ascension', easter.add(const Duration(days: 39))),
      _feast('pentecost', pentecost),
    ]..sort((first, second) => first.start.compareTo(second.start));

    return List.unmodifiable(eventList);
  }

  static EthiopianCalendarEvent _fast(
    String key,
    DateTime start,
    DateTime end,
  ) => EthiopianCalendarEvent(
    nameKey: key,
    start: start,
    end: end,
    isFasting: true,
  );

  static EthiopianCalendarEvent _feast(String key, DateTime date) =>
      EthiopianCalendarEvent(
        nameKey: key,
        start: date,
        end: date,
        isFasting: false,
      );
}
