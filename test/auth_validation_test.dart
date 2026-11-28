import 'package:creation_car_car/screens/login_screen.dart';
import 'package:creation_car_car/screens/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('login requires a valid email or mobile and strong password', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    final fields = find.byType(TextFormField);
    // Clear autofilled credentials to test empty field validation
    await tester.enterText(fields.at(0), '');
    await tester.enterText(fields.at(1), '');
    await tester.tap(find.text('LOGIN'));
    await tester.pumpAndSettle();
    expect(
      find.text('Please enter your mobile number or email'),
      findsOneWidget,
    );
    expect(find.text('Please enter a password'), findsOneWidget);

    await tester.enterText(fields.at(0), 'bad-contact');
    await tester.enterText(fields.at(1), 'weak');
    await tester.tap(find.text('LOGIN'));
    await tester.pumpAndSettle();
    expect(
      find.text('Enter a valid email or 10-digit mobile number'),
      findsOneWidget,
    );
    expect(find.text('Password must be at least 8 characters'), findsOneWidget);
  });

  testWidgets('registration validates every required field', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

    final fields = find.byType(TextFormField);
    // Clear autofilled credentials to test empty field validation
    for (int i = 0; i < 5; i++) {
      await tester.enterText(fields.at(i), '');
    }

    await tester.ensureVisible(find.text('REGISTER'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('REGISTER'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your mobile number'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter a password'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
    await tester.enterText(fields.at(0), 'Sam Driver');
    await tester.enterText(fields.at(1), '12345');
    await tester.enterText(fields.at(2), 'not-an-email');
    await tester.enterText(fields.at(3), 'weak');
    await tester.enterText(fields.at(4), 'different');
    await tester.ensureVisible(find.text('REGISTER'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('REGISTER'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid 10-digit mobile number'), findsOneWidget);
    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Password must be at least 8 characters'), findsOneWidget);
    expect(find.text('Passwords do not match'), findsOneWidget);
  });
}
