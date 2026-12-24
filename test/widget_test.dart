import 'package:flutter_test/flutter_test.dart';
import 'package:twm_mobile/app.dart';

void main() {
  testWidgets('TWM genel kültür ana ekranı açılır', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TwmApp());

    expect(find.text('Türkiye ile öğren'), findsOneWidget);
    expect(find.text('Dersini seç'), findsOneWidget);
    expect(find.text('Tarih'), findsOneWidget);
  });
}
