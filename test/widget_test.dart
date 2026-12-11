import 'package:flutter_test/flutter_test.dart';

import 'package:zema_wengel/main.dart';

void main() {
  testWidgets('App builds the Zema Wengel library', (WidgetTester tester) async {
    await tester.pumpWidget(const ZemaWengelApp());

    expect(find.textContaining('Zema Wengel'), findsOneWidget);
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('Explore the library'), findsOneWidget);
  });
}
