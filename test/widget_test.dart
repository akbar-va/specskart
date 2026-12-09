import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lenskart/main.dart';
import 'package:lenskart/widgets/spectacle_illustration.dart';

void main() {
  testWidgets('Displays Lenskart catalog and filters by category', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LenskartApp());

    expect(find.text('lenskart'), findsOneWidget);
    expect(find.text('Air Classic Rectangle'), findsOneWidget);
    expect(find.byType(SpectacleIllustration), findsWidgets);

    // Filter to Sunglasses
    await tester.tap(find.widgetWithText(ChoiceChip, 'Sunglasses'));
    await tester.pumpAndSettle();

    expect(find.text('Polarized Sky Aviator'), findsOneWidget);
    expect(find.text('Air Classic Rectangle'), findsNothing);
  });

  testWidgets('Opens spectacle details, selects lens, adds to cart, and checks out', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LenskartApp());

    // Tap first spectacle card
    final firstCard = find.text('Air Classic Rectangle');
    await tester.ensureVisible(firstCard);
    await tester.pumpAndSettle();
    await tester.tap(firstCard);
    await tester.pumpAndSettle();

    // Verify spectacle image and details are shown
    expect(find.byType(SpectacleIllustration), findsOneWidget);
    expect(find.text('Spectacle Details'), findsOneWidget);
    expect(find.text('TR90 Flexible'), findsOneWidget);
    expect(find.text('138 mm (Medium)'), findsOneWidget);

    // Tap Buy Now (with default Zero Power Blue-Cut +500 => 1500 + 500 = 2000)
    await tester.tap(find.text('Buy Now • ₹2000'));
    await tester.pumpAndSettle();

    // Verify CartScreen shows item and total
    expect(find.text('My Cart (1)'), findsOneWidget);
    expect(find.text('Place Order • ₹2000'), findsOneWidget);

    // Place Order
    await tester.tap(find.text('Place Order • ₹2000'));
    await tester.pumpAndSettle();

    expect(find.text('Order Confirmed!'), findsOneWidget);
  });
}
