part of '../../../umkm_home_screen.dart';

class _LoginLanguageSelector extends StatelessWidget {
  const _LoginLanguageSelector({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: PopupMenuButton<AppLanguage>(
        tooltip: l10n.text('language'),
        onSelected: (language) => LanguageScope.of(context).setLanguage(language),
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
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
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 2),
              const Icon(Icons.keyboard_arrow_down, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
