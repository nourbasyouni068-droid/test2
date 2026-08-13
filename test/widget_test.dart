import 'package:flutter_test/flutter_test.dart';
import 'package:test2/main.dart';

void main() {
  testWidgets('Tasbeeh counter smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that initial counters display 0 (we have 4 counters starting at 0).
    expect(find.text('0'), findsNWidgets(4));

    // Tap the first '+1' button and trigger a frame.
    await tester.tap(find.text('+1').first);
    await tester.pump();

    // Verify that one counter has incremented to 1 and three remain 0.
    expect(find.text('1'), findsOneWidget);
    expect(find.text('0'), findsNWidgets(3));
  });
}
