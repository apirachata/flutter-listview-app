import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('App renders RegisterScreen correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify that the Register app bar title is displayed.
    expect(find.text('Register'), findsOneWidget);

    // Verify form labels exist.
    expect(find.text('Name:'), findsOneWidget);
    expect(find.text('Department:'), findsOneWidget);
    expect(find.text('Gender:'), findsOneWidget);
    expect(find.text('Birthday:'), findsOneWidget);

    // Verify buttons exist.
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Add'), findsOneWidget);
    expect(find.text('View All'), findsOneWidget);
  });
}
