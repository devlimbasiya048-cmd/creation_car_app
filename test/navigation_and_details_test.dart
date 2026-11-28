import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:creation_car_car/models/service_model.dart';
import 'package:creation_car_car/screens/main_navigation_screen.dart';
import 'package:creation_car_car/screens/service_details_screen.dart';

void main() {
  testWidgets('ServiceDetailsScreen renders downloaded photo carousel and details', (WidgetTester tester) async {
    final testService = ServiceModel(
      id: 'test-ppf',
      name: 'Paint Protection Film (PPF)',
      category: 'Protection (PPF)',
      price: 45000,
      durationMinutes: 48 * 60,
      rating: 4.9,
      reviewsCount: 120,
      description: 'Ultra gloss self healing PPF protection.',
      whatsIncluded: ['Full car coverage', '5-year warranty'],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '5 Years',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: ServiceDetailsScreen(service: testService),
      ),
    );

    expect(find.text('Service Details'), findsOneWidget);
    expect(find.text('Paint Protection Film (PPF)'), findsOneWidget);
    expect(find.text('₹45000'), findsWidgets);
    expect(find.byType(Image), findsWidgets);
    expect(find.text('ORIGINAL SERVICE'), findsOneWidget);
  });

  testWidgets('MainNavigationScreen handles tab switching and back tracking', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MainNavigationScreen(initialIndex: 0),
      ),
    );

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Services'), findsWidgets);

    // Tap on Services tab
    await tester.tap(find.text('Services').first);
    await tester.pumpAndSettle();

    // Verify Services tab is selected
    expect(find.text('Our Services'), findsWidgets);
  });
}
