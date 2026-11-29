part of '../umkm_home_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final phoneController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final otpControllers = List.generate(4, (_) => TextEditingController());
  final otpFocusNodes = List.generate(4, (_) => FocusNode());

  int step = 0;
  bool showNewPassword = false;
  bool showConfirmPassword = false;
  String? phoneError;
  String? confirmError;
  String? resetToken;
  bool submitting = false;

  @override
  void dispose() {
    phoneController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    for (final controller in otpControllers) {
      controller.dispose();
    }
    for (final node in otpFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  Future<void> _continue() async {
    if (step == 0) {
      final phone = phoneController.text.replaceAll(RegExp(r'[^0-9]'), '');
      if (phone.length < 10 || phone.length > 15) {
        setState(() => phoneError = 'Nomor telepon tidak valid.');
        return;
      }
      setState(() => submitting = true);
      try {
        await UmkmAuthApi().requestPasswordOtp(phone);
        if (mounted) setState(() => step = 1);
      } catch (_) {
        if (mounted) setState(() => phoneError = 'Nomor telepon tidak terdaftar.');
      } finally {
        if (mounted) setState(() => submitting = false);
      }
      return;
    }
    if (step == 1) {
      if (otpControllers.any((controller) => controller.text.isEmpty)) {
        _message(context, 'Masukkan kode OTP 4 digit');
        return;
      }
      setState(() => submitting = true);
      try {
        resetToken = await UmkmAuthApi().verifyPasswordOtp(
          phone: phoneController.text.replaceAll(RegExp(r'[^0-9]'), ''),
          otp: otpControllers.map((controller) => controller.text).join(),
        );
        if (mounted) setState(() => step = 2);
      } catch (_) {
        if (mounted) _message(context, 'Kode OTP tidak valid atau sudah kedaluwarsa.');
      } finally {
        if (mounted) setState(() => submitting = false);
      }
      return;
    }
    if (newPasswordController.text.length < 8 ||
        confirmPasswordController.text.isEmpty) {
      _message(context, 'Minimal password 8 karakter');
      return;
    }
    if (newPasswordController.text != confirmPasswordController.text) {
      setState(() => confirmError = 'Password tidak sesuai.');
      return;
    }
    setState(() => submitting = true);
    try {
      await UmkmAuthApi().resetPassword(
        phone: phoneController.text.replaceAll(RegExp(r'[^0-9]'), ''),
        resetToken: resetToken!,
        password: newPasswordController.text,
      );
      if (!mounted) return;
      _message(context, 'Password berhasil diubah');
      Navigator.of(context).pop();
    } catch (_) {
      if (mounted) _message(context, 'Gagal mengubah password.');
    } finally {
      if (mounted) setState(() => submitting = false);
    }
  }

  void _goBack() {
    if (step == 0) {
      Navigator.of(context).pop();
    } else {
      setState(() => step--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Flexible(
              fit: FlexFit.loose,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  if (step > 0) IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: _goBack,
                    icon: const Icon(Icons.arrow_back),
                  ),
                  SizedBox(height: 18),
                  if (step == 0) _buildPhoneStep(),
                  if (step == 1) _buildOtpStep(),
                  if (step == 2) _buildNewPasswordStep(),
                ],
                ),
              ),
            ),
            Transform.translate(
              offset: step == 0 ? Offset(0, -115) : step == 1 ? Offset(0, -100) : Offset(0, -60),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Column(
                  children: [
                    _PdfButton(
                      label: step == 0
                          ? l10n.text('send_verification_code')
                          : step == 1
                          ? l10n.text('verification')
                          : l10n.text('save_password'),
                      onPressed: _continue,
                    ),
                    TextButton(
                      onPressed: step == 1
                          ? (submitting ? null : () async {
                              try {
                                await UmkmAuthApi().requestPasswordOtp(phoneController.text.replaceAll(RegExp(r'[^0-9]'), ''));
                                if (mounted) _message(context, 'Kode OTP dikirim ulang');
                              } catch (_) {
                                if (mounted) _message(context, 'Gagal mengirim ulang OTP.');
                              }
                            })
                          : () => Navigator.of(context).pop(),
                      child: Text(
                        step == 1
                            ? l10n.text('resend_code')
                            : l10n.text('back_to_login'),
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.normal
                        )
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneStep() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 75),
        _AuthHeader(title: l10n.text('forgot_password_title'), subtitle: l10n.text('forgot_password_subtitle')),
        const SizedBox(height: 32),
        TextField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          style: TextStyle(color: phoneError == null ? Colors.black : Colors.red),
          decoration: _authInputDecoration('0812 3456 7890', errorText: phoneError),
          onChanged: (_) => setState(() => phoneError = null),
        ),
      ],
    );
  }

  Widget _buildOtpStep() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 50),
        _AuthHeader(title: l10n.text('otp_verification'), subtitle: l10n.text('otp_subtitle')),
        const SizedBox(height: 22),
        Row(
          children: List.generate(
            otpControllers.length,
            (index) => Flexible(
              fit: FlexFit.loose,
              child: Padding(
                padding: EdgeInsets.only(right: index == 3 ? 0 : 8),
                child: TextField(
                  controller: otpControllers[index],
                  focusNode: otpFocusNodes[index],
                  cursorColor: Colors.black,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  maxLength: 1,
                  onChanged: (value) {
                    if (value.isNotEmpty && index < otpFocusNodes.length - 1) {
                      otpFocusNodes[index + 1].requestFocus();
                    }
                  },
                  decoration: _authInputDecoration('').copyWith(
                    counterText: '',
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNewPasswordStep() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 30),
        _AuthHeader(title: l10n.text('create_password'), subtitle: l10n.text('create_password_subtitle')),
        const SizedBox(height: 24),
        _passwordField(
          l10n.text('new_password'),
          l10n.text('enter_password'),
          newPasswordController,
          obscureText: !showNewPassword,
          suffixIcon: IconButton(
            onPressed: () => setState(() => showNewPassword = !showNewPassword),
            icon: Icon(
              showNewPassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
          ),
        ),
        _passwordField(
          l10n.text('confirm_new_password'),
          l10n.text('enter_password'),
          confirmPasswordController,
          obscureText: !showConfirmPassword,
          suffixIcon: IconButton(
            onPressed: () =>
                setState(() => showConfirmPassword = !showConfirmPassword),
            icon: Icon(
              showConfirmPassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
          ),
        ),
      ],
    );
  }

  Widget _passwordField(
    String label,
    String hint,
    TextEditingController controller, {
    required bool obscureText,
    required Widget suffixIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        style: TextStyle(color: controller == confirmPasswordController && confirmError != null ? Colors.red : Colors.black),
        decoration: _authInputDecoration(hint, errorText: controller == confirmPasswordController ? confirmError : null, suffixIcon: suffixIcon),
      ),
    );
  }
}
