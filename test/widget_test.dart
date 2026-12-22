import 'package:flutter_test/flutter_test.dart';
import 'package:twm_mobile/app.dart';

void main() {
  testWidgets('TWM kule savunma ekranı açılır', (WidgetTester tester) async {
    await tester.pumpWidget(const TwmApp());

    expect(find.text('TWM SAVAŞ HARİTASI'), findsOneWidget);
    expect(find.text('Kız Kulesi'), findsOneWidget);
  });
}
