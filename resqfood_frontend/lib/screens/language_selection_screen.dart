import 'package:flutter/material.dart';

import '../localization/app_localizations.dart';
import '../localization/language_scope.dart';
import '../theme/app_theme.dart';
import 'onboarding_screen.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  AppLanguage selectedLanguage = AppLanguage.indonesian;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations(selectedLanguage);
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.language_rounded,
                color: AppColors.pdfText,
                size: 42,
              ),
              const SizedBox(height: 28),
              Text(
                l10n.text('choose_language'),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.text('choose_language_subtitle'),
                style: const TextStyle(color: AppColors.pdfMuted),
              ),
              const SizedBox(height: 32),
              ...AppLanguage.values.map(
                (language) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _LanguageOption(
                    language: language,
                    selected: selectedLanguage == language,
                    onTap: () => setState(() => selectedLanguage = language),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: () async {
                    await LanguageScope.of(context)
                        .setLanguage(selectedLanguage);
                    if (!context.mounted) return;
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const OnboardingScreen(),
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.pdfText,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                  ),
                  child: Text(l10n.text('continue')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = language == AppLanguage.indonesian
        ? context.l10n.text('indonesian')
        : context.l10n.text('english');
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.pdfText : AppColors.pdfBorder,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off_outlined,
            ),
          ],
        ),
      ),
    );
  }
}

class LanguageSettingsScreen extends StatelessWidget {
  const LanguageSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LanguageScope.of(context);
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(l10n.text('language_settings')),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l10n.text('language_settings_subtitle'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 18),
          ...AppLanguage.values.map(
            (language) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _LanguageOption(
                language: language,
                selected: controller.language == language,
                onTap: () async {
                  await controller.setLanguage(language);
                  if (context.mounted) Navigator.of(context).pop();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
