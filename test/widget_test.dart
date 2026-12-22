import 'package:flutter_test/flutter_test.dart';

import 'package:classwork3/app.dart';

void main() {
  testWidgets('bottom navigation opens calculator pages', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ClassworkApp());

    expect(find.text('Choose a page to get started.'), findsNothing);
    expect(find.text('First number'), findsOneWidget);

    await tester.tap(find.text('Area'));
    await tester.pumpAndSettle();
    expect(find.text('Radius'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
  });

  testWidgets('student deletion asks for confirmation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ClassworkApp());
    await tester.tap(find.text('Students'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Delete').first);
    await tester.pumpAndSettle();
    expect(find.text('Delete student?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsOneWidget);

    await tester.tap(find.text('Delete').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();
    expect(find.text('Aarav Sharma'), findsNothing);
  });
}
