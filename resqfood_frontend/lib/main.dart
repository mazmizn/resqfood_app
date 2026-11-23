import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'localization/app_localizations.dart';
import 'localization/language_scope.dart';
import 'screens/language_selection_screen.dart';
import 'screens/onboarding_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ResQFoodApp());
}

class ResQFoodApp extends StatelessWidget {
  const ResQFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const LanguageScope(child: _LocalizedResQFoodApp());
  }
}

class _LocalizedResQFoodApp extends StatelessWidget {
  const _LocalizedResQFoodApp();

  @override
  Widget build(BuildContext context) {
    final controller = LanguageScope.of(context);
    return MaterialApp(
      title: 'ResQFood',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: controller.locale,
      supportedLocales: const [Locale('id'), Locale('en')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: !controller.isReady
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : controller.hasSavedLanguage
          ? const OnboardingScreen()
          : const LanguageSelectionScreen(),
    );
  }
}
