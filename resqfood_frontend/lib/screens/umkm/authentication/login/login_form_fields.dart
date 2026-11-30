part of '../../../umkm_home_screen.dart';

class _LoginFields extends StatelessWidget {
  const _LoginFields({required this.state, required this.l10n, required this.keyboardOpen});

  final _UmkmLoginScreenState state;
  final AppLocalizations l10n;
  final bool keyboardOpen;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: state.phoneController,
          enabled: !state.submitting,
          keyboardType: TextInputType.phone,
          style: TextStyle(color: state.phoneError == null ? Colors.black : Colors.red),
          decoration: _authInputDecoration(l10n.text('phone_hint'), errorText: state.phoneError),
          onChanged: (_) => state.setState(() {
            state.phoneError = null;
            state.loginError = null;
          }),
        ),
        SizedBox(height: keyboardOpen ? 10 : 18),
        TextField(
          controller: state.passwordController,
          enabled: !state.submitting,
          style: TextStyle(
            color: state.passwordError == null && state.loginError == null
                ? Colors.black
                : Colors.red,
          ),
          obscureText: !state._loginPasswordVisible,
          decoration: _authInputDecoration(
            l10n.text('enter_password'),
            errorText: state.passwordError ?? state.loginError,
            suffixIcon: IconButton(
              onPressed: () => state.setState(
                () => state._loginPasswordVisible = !state._loginPasswordVisible,
              ),
              icon: Icon(
                state._loginPasswordVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),
          onChanged: (_) => state.setState(() {
            state.passwordError = null;
            state.loginError = null;
          }),
        ),
      ],
    );
  }
}
