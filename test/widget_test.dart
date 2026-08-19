import 'package:flutter_test/flutter_test.dart';
import 'package:shipaton/main.dart';

void main() {
  testWidgets('DayflowApp smoke test', (WidgetTester tester) async {
    // Build DayflowApp and trigger a frame.
    await tester.pumpWidget(const DayflowApp());
    await tester.pumpAndSettle();

    // Verify that Dayflow title and Today's Flow are rendered.
    expect(find.text('Dayflow'), findsWidgets);
    expect(find.text("Today's Flow"), findsOneWidget);
  });
}
