import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:creation_car_car/screens/home_screen.dart';
import 'package:creation_car_car/screens/services_screen.dart';
import 'package:creation_car_car/screens/cart_screen.dart';

void main() {
  testWidgets('HomeScreen displays 3 featured services and 2 festival offers',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Verify header location text is present
    expect(find.text('Current Location'), findsOneWidget);
    expect(find.text('Nagrik bank chowk, Rajkot'), findsOneWidget);

    // 2. Verify 3 actual services are shown (not category grid)
    expect(find.text('Car aroma therapy - Basic'), findsOneWidget);
    expect(find.text('9H Ceramic Coating Shield'), findsOneWidget);
    expect(find.text('Full Body PPF Protection'), findsOneWidget);

    // 3. Verify Festival Offers are shown
    expect(find.text('Festival Special Offers'), findsOneWidget);
    expect(find.text('Navratri Special Offer'), findsOneWidget);
    expect(find.text('ACTIVE'), findsOneWidget);
    expect(find.text('Valid: 15 Oct 2026 - 24 Oct 2026'), findsOneWidget);
    expect(find.text('APPLY OFFER'), findsOneWidget);

    expect(find.text('Diwali Mahotsav Offer'), findsOneWidget);
    expect(find.text('UPCOMING'), findsOneWidget);
    expect(find.text('Valid: 01 Nov 2026 - 15 Nov 2026'), findsOneWidget);
    expect(find.text('STARTS 01 NOV'), findsOneWidget);

    // 4. Verify Featured Packages and Why Creation Car Care are removed
    expect(find.text('Featured Packages'), findsNothing);
    expect(find.text('Why Creation Car Care?'), findsNothing);
  });

  testWidgets('ServicesScreen supports 4 category tabs and filters services',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ServicesScreen(),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Verify 4 Category tabs exist
    expect(find.text('Correction'), findsWidgets);
    expect(find.text('Protection (PPF)'), findsWidgets);
    expect(find.text('Ceramic Coating'), findsWidgets);
    expect(find.text('Washing & Spa'), findsWidgets);

    // 2. Initial category is Correction
    expect(find.text('Car aroma therapy - Basic'), findsOneWidget);

    // 3. Switch to Ceramic Coating tab
    await tester.tap(find.text('Ceramic Coating'));
    await tester.pumpAndSettle();
    expect(find.text('9H Nano Ceramic Coating'), findsOneWidget);

    // 4. Switch to Washing & Spa tab
    await tester.ensureVisible(find.text('Washing & Spa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Washing & Spa'));
    await tester.pumpAndSettle();
    expect(find.text('Express Foam Wash & Vacuum'), findsOneWidget);

    // 5. Test + Add button navigates to CartScreen
    await tester.tap(find.text('+ Add').first);
    await tester.pumpAndSettle();
    expect(find.byType(CartScreen), findsOneWidget);
  });
}
