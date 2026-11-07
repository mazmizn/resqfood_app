import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:resqfood_app/main.dart';

void main() {
  testWidgets('onboarding leads to the UMKM login and dashboard',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ResQFoodApp());

    expect(find.text('Produce Just Enough,\nReduce Waste'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back!'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Login'), 300,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Good afternoon!'), findsOneWidget);
    expect(find.text('Food Rescue'), findsOneWidget);
    expect(find.text('Choco Croissant'), findsOneWidget);
  });
}
