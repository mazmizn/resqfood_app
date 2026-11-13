import 'package:flutter/material.dart';

import '../localization/app_localizations.dart';
import '../localization/language_scope.dart';
import '../theme/app_theme.dart';
import 'umkm_home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final controller = PageController();
  int page = 0;

  final slides = const [
    (
      image: 'assets/images/logo3.png',
      title: 'Don\'t Let Good Food \nGo to Waste',
      description: 'ResQFood helps reduce surplus products and prevent \nperfectly good food from ending up as waste.',
    ),
    (
      image: 'assets/images/logo2.png',
      title: 'Produce Just Enough,\nReduce Waste',
      description: 'Get production recommendations based on demand\nto help prevent overproduction.',
    ),
    (
      image: 'assets/images/logo1.png',
      title: 'Give Your Products a \nSecond Chance',
      description: 'Sell, donate, or redistribute unsold products to people and organizations that can put them to good use.',
    ),
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final slides = [
      (
        image: 'assets/images/logo3.png',
        title: l10n.text('onboarding_title_1'),
        description: l10n.text('onboarding_description_1'),
      ),
      (
        image: 'assets/images/logo2.png',
        title: l10n.text('onboarding_title_2'),
        description: l10n.text('onboarding_description_2'),
      ),
      (
        image: 'assets/images/logo1.png',
        title: l10n.text('onboarding_title_3'),
        description: l10n.text('onboarding_description_3'),
      ),
    ];
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: PopupMenuButton<AppLanguage>(
                  tooltip: l10n.text('language'),
                  onSelected: (language) {
                    LanguageScope.of(context).setLanguage(language);
                  },
                  itemBuilder: (_) => AppLanguage.values
                      .map(
                        (language) => PopupMenuItem<AppLanguage>(
                          value: language,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                language == AppLanguage.indonesian
                                    ? Icons.translate
                                    : Icons.language,
                                size: 18,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                language == AppLanguage.indonesian
                                    ? l10n.text('indonesian')
                                    : l10n.text('english'),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.pdfBorder),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.language_outlined, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          l10n.language == AppLanguage.indonesian
                              ? l10n.text('indonesian')
                              : l10n.text('english'),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Icon(Icons.keyboard_arrow_down, size: 18),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: slides.length,
                onPageChanged: (value) => setState(() => page = value),
                itemBuilder: (_, index) {
                  final item = slides[index];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(20, 52, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Center(
                            child: Image.asset(item.image, height: 330),
                          ),
                        ),
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item.description,
                          style: const TextStyle(
                            color: AppColors.pdfMuted,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            slides.length,
                            (dot) => AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: dot == page ? 26 : 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: dot == page
                                    ? AppColors.pdfText
                                    : AppColors.pdfBorder,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: _PdfButton(
                label: page == slides.length - 1
                    ? l10n.text('get_started')
                    : l10n.text('next'),
                onPressed: () {
                  if (page == slides.length - 1) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const UmkmLoginScreen(),
                      ),
                    );
                  } else {
                    controller.nextPage(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOut,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PdfButton extends StatelessWidget {
  const _PdfButton({required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    width: double.infinity,
    child: FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.pdfText,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
      ),
      child: Text(label),
    ),
  );
}
