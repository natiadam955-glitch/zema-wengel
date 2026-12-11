import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';

import 'package:zema_wengel/main.dart';

void main() {
  testWidgets('App builds the Zema Wengel library', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ZemaWengelApp());

    expect(find.textContaining('Zema Wengel'), findsOneWidget);
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('Explore the library'), findsOneWidget);
    expect(
      find.text('Your saved Mezmur and Zema playlists will appear here soon.'),
      findsOneWidget,
    );
    expect(find.text('Sync Favorites'), findsOneWidget);
    expect(find.text('Prototype'), findsNothing);
  });

  testWidgets('Studio exposes upload, prompt, lyrics, and kignit controls', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ZemaWengelApp());

    await tester.tap(find.text('Studio').last);
    await tester.pumpAndSettle();

    expect(find.text('Tap to Upload Audio File'), findsOneWidget);
    expect(find.text('Prompt'), findsOneWidget);
    expect(find.text('Lyrics'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Kignit (Mode)').first,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Kignit (Mode)'), findsOneWidget);
    expect(find.text('Convert Audio to Mezmur'), findsOneWidget);
  });

  testWidgets('Calendar displays calculated feasts and fasting periods', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ZemaWengelApp());

    await tester.tap(find.text('Calendar').last);
    await tester.pumpAndSettle();

    expect(find.text('Fasting periods'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Feast days'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Feast days'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Fast of Nineveh'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Fast of Nineveh'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Fasika (Easter)'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Fasika (Easter)'), findsOneWidget);
  });

  testWidgets('Language menu switches the app to Amharic', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ZemaWengelApp());

    await tester.tap(find.byTooltip('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('አማርኛ'));
    await tester.pumpAndSettle();

    expect(find.text('እንኳን ደህና መጡ'), findsOneWidget);
  });
}
