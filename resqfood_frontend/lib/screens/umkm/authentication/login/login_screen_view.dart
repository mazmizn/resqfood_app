part of '../../../umkm_home_screen.dart';

Widget buildLoginScreen(_UmkmLoginScreenState state, BuildContext context) {
  final l10n = context.l10n;
  final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
  return Scaffold(
    backgroundColor: AppColors.pdfBackground,
    body: SafeArea(
      child: Column(
        children: [
          Flexible(
            fit: FlexFit.loose,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                child: Column(
                  children: [
                    _LoginLanguageSelector(l10n: l10n),
                    SizedBox(height: keyboardOpen ? 12 : 50),
                    _AuthHeader(
                      title: l10n.text('welcome_back'),
                      subtitle: l10n.text('login_subtitle'),
                      imageHeight: keyboardOpen ? 92 : 180,
                    ),
                    SizedBox(height: keyboardOpen ? 12 : 28),
                    _LoginFields(
                      state: state,
                      l10n: l10n,
                      keyboardOpen: keyboardOpen,
                    ),
                    SizedBox(height: keyboardOpen ? 8 : 16),
                    _LoginOptions(state: state, l10n: l10n),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: _LoginActions(state: state, l10n: l10n),
          ),
        ],
      ),
    ),
  );
}
