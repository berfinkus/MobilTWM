import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:twm_mobile/app.dart';

void main() {
  testWidgets('İstanbul ana ekranı Adalar keşfine götürür', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TwmApp());

    expect(find.text('İstanbul seni bekliyor'), findsOneWidget);
    await tester.tap(find.byKey(const Key('adalar-feature')));
    await tester.pumpAndSettle();

    expect(find.text('Büyükada İskelesi'), findsOneWidget);
    expect(find.text('Aya Yorgi Manastırı'), findsOneWidget);
  });

  testWidgets('Üsküdar bölgesinde Kız Kulesi görünür', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TwmApp());

    await tester.scrollUntilVisible(
      find.byKey(const Key('uskudar-region')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byKey(const Key('uskudar-region')));
    await tester.pumpAndSettle();

    expect(find.text('Kız Kulesi'), findsOneWidget);
  });
}
