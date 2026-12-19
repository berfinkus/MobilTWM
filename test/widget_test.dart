import 'package:flutter_test/flutter_test.dart';
import 'package:twm_mobile/app.dart';

void main() {
  testWidgets('TWM keşif ana ekranı açılır', (WidgetTester tester) async {
    await tester.pumpWidget(const TwmApp());

    expect(find.text('Travel With Me'), findsOneWidget);
    expect(find.text('Şehirleri keşfet'), findsOneWidget);
  });
}
