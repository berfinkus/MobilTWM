import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:twm_mobile/app.dart';

void main() {
  testWidgets('TWM karşılama ekranı açılır', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const TwmApp());
    await tester.pumpAndSettle();

    expect(find.text('Bilgini haritala,\nhedefine ulaş.'), findsOneWidget);
    expect(find.text('Hemen başla'), findsOneWidget);
  });
}
