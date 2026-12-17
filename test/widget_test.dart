import 'package:flutter_test/flutter_test.dart';
import 'package:assignment1/main.dart';

void main() {
  testWidgets('Assignment 2 shows the original screens and registration form',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AssignmentApp());

    expect(find.text('My Profile'), findsOneWidget);
    expect(find.text('Catalog'), findsOneWidget);

    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Full name'), findsOneWidget);

    await tester.ensureVisible(find.text('Submit'));
await tester.pumpAndSettle();
await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();
    expect(find.text('Full name is required.'), findsOneWidget);
    expect(find.text('Email is required.'), findsOneWidget);
  });
}
