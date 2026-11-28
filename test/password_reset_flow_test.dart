import 'package:creation_car_car/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('password reset navigates through OTP and new password', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    await tester.tap(find.text('Forgot Password?'));
    await tester.pumpAndSettle();
    expect(find.text('FORGOT PASSWORD?'), findsOneWidget);

    await tester.tap(find.text('SEND RESET CODE'));
    await tester.pumpAndSettle();
    expect(
      find.text('Please enter your mobile number or email'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextFormField).first, 'not-an-email');
    await tester.tap(find.text('SEND RESET CODE'));
    await tester.pumpAndSettle();
    expect(
      find.text('Enter a valid email or 10-digit mobile number'),
      findsOneWidget,
    );

    await tester.enterText(
      find.byType(TextFormField).first,
      'user@example.com',
    );
    await tester.tap(find.text('SEND RESET CODE'));
    await tester.pumpAndSettle();
    expect(find.text('OTP VERIFICATION'), findsOneWidget);
    expect(find.text('user@example.com'), findsOneWidget);

    final otpFields = find.byType(TextField);
    for (var index = 0; index < 6; index++) {
      await tester.enterText(otpFields.at(index), '$index');
    }
    await tester.tap(find.text('VERIFY CODE'));
    await tester.pumpAndSettle();
    expect(find.text('CREATE NEW PASSWORD'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('OTP VERIFICATION'), findsOneWidget);

    await tester.tap(find.text('VERIFY CODE'));
    await tester.pumpAndSettle();
    final passwordFields = find.byType(TextFormField);
    await tester.enterText(passwordFields.at(0), 'Newpass123');
    await tester.enterText(passwordFields.at(1), 'different');
    await tester.tap(find.text('UPDATE PASSWORD'));
    await tester.pumpAndSettle();
    expect(find.text('Passwords do not match'), findsOneWidget);

    await tester.enterText(passwordFields.at(1), 'Newpass123');
    await tester.tap(find.text('UPDATE PASSWORD'));
    await tester.pumpAndSettle();
    expect(find.text('WELCOME BACK'), findsOneWidget);
  });
}
