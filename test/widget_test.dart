import 'package:flutter_test/flutter_test.dart';
import 'package:asa_classes/main.dart';

void main() {
  testWidgets('App launches correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const ASAClassesApp());
    // Verify the splash screen renders
    expect(find.text('ASA Classes'), findsOneWidget);
  });
}
