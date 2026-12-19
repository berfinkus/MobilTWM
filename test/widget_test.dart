import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:twm_mobile/app.dart';

void main() {
  testWidgets('TWM keşif ana ekranı açılır', (WidgetTester tester) async {
    await tester.pumpWidget(const TwmApp());

    expect(find.text('Bugün nereye\ngidiyoruz?'), findsOneWidget);
    expect(find.text('Şehirleri keşfet'), findsOneWidget);
  });

  testWidgets('şehir seçimi rota ekranına götürür', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TwmApp());

    await tester.scrollUntilVisible(
      find.text('Şehirleri keşfet'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Şehirleri keşfet'));
    await tester.pumpAndSettle();
    expect(find.text('Bir şehir seç'), findsOneWidget);

    await tester.tap(find.text('İstanbul').first);
    await tester.pumpAndSettle();
    expect(find.text('Büyükada günübirlik keşif'), findsOneWidget);
    expect(find.text('Rotayı başlat (+50 puan)'), findsOneWidget);
  });
}
