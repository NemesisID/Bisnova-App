import 'package:flutter_test/flutter_test.dart';
import 'package:bisnova_v001/main.dart';

void main() {
  testWidgets('App should start with splash screen', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BisnovaApp());

    // Verify that the splash screen is shown initially
    expect(find.text('BISNOVA'), findsOneWidget);
  });
}
