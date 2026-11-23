import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:resqfood_app/main.dart';
import 'package:resqfood_app/screens/language_selection_screen.dart';
import 'package:resqfood_app/screens/onboarding_screen.dart';

void main() {
  testWidgets('first launch asks for a language before onboarding', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ResQFoodApp());
    await tester.pumpAndSettle();

    expect(find.byType(LanguageSelectionScreen), findsOneWidget);
    await tester.tap(find.text('English'));
    final continueLabel = find.text('Continue').evaluate().isNotEmpty
        ? 'Continue'
        : 'Lanjutkan';
    await tester.tap(find.text(continueLabel));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
  });
}
