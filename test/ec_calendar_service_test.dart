import 'package:flutter_test/flutter_test.dart';
import 'package:zema_wengel/calendar/ec_calendar_service.dart';

void main() {
  group('EthiopianCalendarService', () {
    test('converts Ethiopian new year boundaries', () {
      expect(
        EthiopianCalendarService.ethiopianYearAt(DateTime.utc(2024, 9, 10)),
        2016,
      );
      expect(
        EthiopianCalendarService.ethiopianYearAt(DateTime.utc(2024, 9, 11)),
        2017,
      );
    });

    test('converts fixed Ethiopian feast dates', () {
      expect(
        EthiopianCalendarService.ethiopianToGregorian(2018, 1, 17),
        DateTime.utc(2025, 9, 27),
      );
      expect(
        EthiopianCalendarService.ethiopianToGregorian(2018, 4, 29),
        DateTime.utc(2026, 1, 7),
      );
      expect(
        EthiopianCalendarService.ethiopianToGregorian(2018, 5, 11),
        DateTime.utc(2026, 1, 19),
      );
    });

    test('computes Orthodox Easter dates across leap cycles', () {
      expect(
        EthiopianCalendarService.orthodoxEaster(2024),
        DateTime.utc(2024, 5, 5),
      );
      expect(
        EthiopianCalendarService.orthodoxEaster(2025),
        DateTime.utc(2025, 4, 20),
      );
      expect(
        EthiopianCalendarService.orthodoxEaster(2026),
        DateTime.utc(2026, 4, 12),
      );
    });

    test('returns sorted feast and fasting events for the EC year', () {
      final events = EthiopianCalendarService.eventsForEthiopianYear(2018);
      expect(events, isNotEmpty);
      expect(
        events.map((event) => event.start),
        orderedEquals(events.map((event) => event.start).toList()..sort()),
      );
      expect(events.any((event) => event.nameKey == 'fasika'), isTrue);
      expect(events.any((event) => event.nameKey == 'great_fast'), isTrue);
    });

    test('rejects invalid Ethiopian dates', () {
      expect(
        () => EthiopianCalendarService.ethiopianToGregorian(2018, 14, 1),
        throwsArgumentError,
      );
      expect(
        () => EthiopianCalendarService.ethiopianToGregorian(2018, 13, 6),
        throwsArgumentError,
      );
    });
  });
}
