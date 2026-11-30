part of '../../../umkm_home_screen.dart';

class _LoginActions extends StatelessWidget {
  const _LoginActions({required this.state, required this.l10n});

  final _UmkmLoginScreenState state;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _PdfButton(
          label: state.submitting ? 'Memproses...' : l10n.text('login'),
          onPressed: state.submitting ? () {} : state._signIn,
        ),
        Center(
          child: TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const RegistrationRoleSelectionScreen(),
              ),
            ),
            child: Text.rich(
              TextSpan(
                text: l10n.text('dont_have_account'),
                style: TextStyle(
                  color: AppColors.pdfText,
                  fontWeight: FontWeight.normal,
                ),
                children: [
                  TextSpan(
                    text: l10n.text('sign_up'),
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
