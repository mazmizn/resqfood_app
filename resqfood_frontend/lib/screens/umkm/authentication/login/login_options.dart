part of '../../../umkm_home_screen.dart';

class _LoginOptions extends StatelessWidget {
  const _LoginOptions({required this.state, required this.l10n});

  final _UmkmLoginScreenState state;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () => state.setState(() => state.rememberMe = !state.rememberMe),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: Checkbox(
                    value: state.rememberMe,
                    onChanged: (value) => state.setState(
                      () => state.rememberMe = value ?? false,
                    ),
                    side: const BorderSide(color: Colors.black),
                  ),
                ),
                const SizedBox(width: 6),
                Text(l10n.text('remember_me')),
              ],
            ),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
          ),
          child: Text(
            l10n.text('forgot_password'),
            style: TextStyle(color: AppColors.pdfText),
          ),
        ),
      ],
    );
  }
}
