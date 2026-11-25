import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/production_product_api.dart';
import '../services/production_recommendation_service.dart';

import '../localization/app_localizations.dart';
import '../localization/language_scope.dart';
import 'buyer_home_screen.dart';
import 'community_food_screen.dart';
import 'community_waste_screen.dart';
import 'language_selection_screen.dart';
import '../theme/app_theme.dart';

enum _DemoAccountStatus {
  active,
  approved,
  pending,
  rejected,
  suspended,
  invalid,
}

class _DemoAccount {
  const _DemoAccount(this.email, this.roleKey, this.status);

  final String email;
  final String roleKey;
  final _DemoAccountStatus status;
}

const _demoAccounts = [
  _DemoAccount('buyer@resqfood.id', 'buyer', _DemoAccountStatus.active),
  _DemoAccount('umkm@resqfood.id', 'umkm', _DemoAccountStatus.approved),
  _DemoAccount(
    'pangan@resqfood.id',
    'food_community',
    _DemoAccountStatus.active,
  ),
  _DemoAccount(
    'limbah@resqfood.id',
    'waste_community',
    _DemoAccountStatus.active,
  ),
  _DemoAccount('pending@resqfood.id', 'pending', _DemoAccountStatus.pending),
  _DemoAccount('rejected@resqfood.id', 'rejected', _DemoAccountStatus.rejected),
  _DemoAccount(
    'suspended@resqfood.id',
    'suspended',
    _DemoAccountStatus.suspended,
  ),
  _DemoAccount('invalid@resqfood.id', 'invalid', _DemoAccountStatus.invalid),
];

class UmkmLoginScreen extends StatefulWidget {
  const UmkmLoginScreen({super.key});

  @override
  State<UmkmLoginScreen> createState() => _UmkmLoginScreenState();
}

class _UmkmLoginScreenState extends State<UmkmLoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;
  String? loginError;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    final l10n = context.l10n;
    final email = emailController.text.trim().toLowerCase();
    final password = passwordController.text;
    if (email.isEmpty || password.length < 6) {
      setState(() => loginError = l10n.text('invalid_credentials'));
      return;
    }

    final account = _demoAccounts
        .where((candidate) => candidate.email == email)
        .firstOrNull;
    if (account == null) {
      setState(() => loginError = l10n.text('invalid_credentials'));
      return;
    }

    switch (account.status) {
      case _DemoAccountStatus.approved:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const UmkmHomeScreen()),
        );
      case _DemoAccountStatus.active:
        if (account.roleKey == 'buyer') {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const BuyerHomeScreen()),
          );
          return;
        }
        if (account.roleKey == 'food_community') {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const FoodCommunityHomeScreen()),
          );
          return;
        }
        if (account.roleKey == 'waste_community') {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const WasteCommunityHomeScreen()),
          );
          return;
        }
        _message(
          context,
          l10n
              .text('role_page_unavailable')
              .replaceFirst('{role}', l10n.text(account.roleKey)),
        );
      case _DemoAccountStatus.pending:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const PendingRegistrationScreen()),
        );
      case _DemoAccountStatus.rejected:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const RejectedRegistrationScreen()),
        );
      case _DemoAccountStatus.suspended:
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const SuspendedAccountScreen()),
        );
      case _DemoAccountStatus.invalid:
        setState(() => loginError = l10n.text('invalid_credentials'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Align(
              alignment: Alignment.centerRight,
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
            const SizedBox(height: 24),
            Text(
              l10n.text('welcome_back'),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.text('login_subtitle'),
              style: TextStyle(color: AppColors.pdfMuted),
            ),
            const SizedBox(height: 32),
            _PdfLabel(l10n.text('email')),
            const SizedBox(height: 8),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(hintText: l10n.text('email_hint')),
              onChanged: (_) {
                if (loginError != null) {
                  setState(() => loginError = null);
                }
              },
            ),
            const SizedBox(height: 18),
            _PdfLabel(l10n.text('password')),
            const SizedBox(height: 8),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: l10n.text('enter_password'),
                suffixIcon: Icon(Icons.visibility_outlined, size: 19),
                errorText: loginError,
                errorMaxLines: 2,
                errorBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                ),
                focusedErrorBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red, width: 2),
                ),
              ),
              onChanged: (_) {
                if (loginError != null) {
                  setState(() => loginError = null);
                }
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => rememberMe = !rememberMe),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: Checkbox(
                            value: rememberMe,
                            onChanged: (value) =>
                                setState(() => rememberMe = value ?? false),
                            side: const BorderSide(color: AppColors.pdfBorder),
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
                    MaterialPageRoute(
                      builder: (_) => const ForgotPasswordScreen(),
                    ),
                  ),
                  child: Text(
                    l10n.text('forgot_password'),
                    style: TextStyle(color: AppColors.pdfText),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 270),
            _PdfButton(label: l10n.text('login'), onPressed: _signIn),
            const SizedBox(height: 10),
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
                    style: TextStyle(color: AppColors.pdfText),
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
        ),
      ),
    );
  }
}

class PendingRegistrationScreen extends StatelessWidget {
  const PendingRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFF8DD),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.schedule_rounded,
                    color: Color(0xFF9A7100),
                    size: 36,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  l10n.text('pending_status'),
                  style: const TextStyle(
                    color: Color(0xFFC52D12),
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.text('pending_title'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 280),
                  child: Text(
                    l10n.text('pending_description'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.pdfMuted,
                      fontSize: 11,
                      height: 1.35,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: _PdfButton(
                    label: l10n.text('back_to_login'),
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const UmkmLoginScreen(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RejectedRegistrationScreen extends StatelessWidget {
  const RejectedRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFE9E9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Color(0xFFE32626),
                    size: 36,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  l10n.text('rejected_status'),
                  style: const TextStyle(
                    color: Color(0xFFC52D12),
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.text('rejected_title'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 280),
                  child: Text(
                    l10n.text('rejected_description'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.pdfMuted,
                      fontSize: 11,
                      height: 1.35,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: _PdfButton(
                    label: l10n.text('back_to_login'),
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const UmkmLoginScreen(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SuspendedAccountScreen extends StatelessWidget {
  const SuspendedAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFE9E9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shield_outlined,
                    color: Color(0xFFE32626),
                    size: 36,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  l10n.text('suspended_status'),
                  style: const TextStyle(
                    color: Color(0xFFC52D12),
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.text('suspended_title'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 280),
                  child: Text(
                    l10n.text('suspended_description'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.pdfMuted,
                      fontSize: 11,
                      height: 1.35,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.text('support_email'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.pdfText,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: _PdfButton(
                    label: l10n.text('back_to_login'),
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const UmkmLoginScreen(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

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

  void _continue() {
    if (step == 0) {
      if (phoneController.text.trim().isEmpty) {
        _message(context, 'Masukkan nomor telepon terlebih dahulu');
        return;
      }
      setState(() => step = 1);
      return;
    }
    if (step == 1) {
      if (otpControllers.any((controller) => controller.text.isEmpty)) {
        _message(context, 'Masukkan kode OTP 4 digit');
        return;
      }
      setState(() => step = 2);
      return;
    }
    if (newPasswordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      _message(context, 'Lengkapi password baru terlebih dahulu');
      return;
    }
    if (newPasswordController.text != confirmPasswordController.text) {
      _message(context, 'Password baru dan konfirmasi harus sama');
      return;
    }
    _message(context, 'Password berhasil diubah');
    Navigator.of(context).pop();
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
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                children: [
                  IconButton(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.zero,
                    onPressed: _goBack,
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(height: 18),
                  if (step == 0) _buildPhoneStep(),
                  if (step == 1) _buildOtpStep(),
                  if (step == 2) _buildNewPasswordStep(),
                ],
              ),
            ),
            Padding(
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
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: step == 1
                        ? () => _message(context, 'Kode OTP dikirim ulang')
                        : () => Navigator.of(context).pop(),
                    child: Text(
                      step == 1
                          ? l10n.text('resend_code')
                          : l10n.text('back_to_login'),
                    ),
                  ),
                ],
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
        Text(
          l10n.text('forgot_password_title'),
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.text('forgot_password_subtitle'),
          style: TextStyle(color: AppColors.pdfMuted),
        ),
        const SizedBox(height: 32),
        _PdfLabel(l10n.text('phone_number')),
        const SizedBox(height: 8),
        TextField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(hintText: '0812 3456 7890'),
        ),
      ],
    );
  }

  Widget _buildOtpStep() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.text('otp_verification'),
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.text('otp_subtitle'),
          style: TextStyle(color: AppColors.pdfMuted),
        ),
        const SizedBox(height: 22),
        Row(
          children: List.generate(
            otpControllers.length,
            (index) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index == 3 ? 0 : 8),
                child: TextField(
                  controller: otpControllers[index],
                  focusNode: otpFocusNodes[index],
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  maxLength: 1,
                  onChanged: (value) {
                    if (value.isNotEmpty && index < otpFocusNodes.length - 1) {
                      otpFocusNodes[index + 1].requestFocus();
                    }
                  },
                  decoration: const InputDecoration(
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
        Text(
          l10n.text('create_password'),
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.text('create_password_subtitle'),
          style: TextStyle(color: AppColors.pdfMuted),
        ),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PdfLabel(label),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            obscureText: obscureText,
            decoration: InputDecoration(hintText: hint, suffixIcon: suffixIcon),
          ),
        ],
      ),
    );
  }
}

class RegistrationRoleSelectionScreen extends StatelessWidget {
  const RegistrationRoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        backgroundColor: AppColors.pdfBackground,
        title: Text(l10n.text('choose_user_type')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l10n.text('choose_user_type_subtitle'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 24),
          _RegistrationRoleCard(
            icon: Icons.shopping_bag_outlined,
            title: l10n.text('budget_buyer'),
            subtitle: l10n.text('budget_buyer_subtitle'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const BuyerRegistrationScreen(),
              ),
            ),
          ),
          _RegistrationRoleCard(
            icon: Icons.storefront_outlined,
            title: l10n.text('umkm_owner'),
            subtitle: l10n.text('umkm_owner_subtitle'),
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const RegisterScreen())),
          ),
          _RegistrationRoleCard(
            icon: Icons.groups_outlined,
            title: l10n.text('community'),
            subtitle: l10n.text('community_subtitle'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const CommunityPartnershipScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RegistrationRoleCard extends StatelessWidget {
  const _RegistrationRoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, color: AppColors.pdfOrange, size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(subtitle),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        onTap: onTap,
      ),
    );
  }
}

class BuyerRegistrationScreen extends StatefulWidget {
  const BuyerRegistrationScreen({super.key});

  @override
  State<BuyerRegistrationScreen> createState() =>
      _BuyerRegistrationScreenState();
}

class _BuyerRegistrationScreenState extends State<BuyerRegistrationScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  bool showPassword = false;
  bool showConfirmPassword = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void _register() {
    final l10n = context.l10n;
    if ([
      nameController,
      emailController,
      phoneController,
      passwordController,
      confirmController,
    ].any((controller) => controller.text.trim().isEmpty)) {
      _message(context, l10n.text('complete_required_data'));
      return;
    }
    if (passwordController.text.length < 6 ||
        passwordController.text != confirmController.text) {
      _message(context, l10n.text('password_not_match'));
      return;
    }
    _message(context, l10n.text('registration_success'));
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        backgroundColor: AppColors.pdfBackground,
        title: Text(l10n.text('buyer_registration')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Text(
            l10n.text('buyer_registration_subtitle'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 22),
          _buyerField(
            l10n.text('full_name'),
            l10n.text('name_hint'),
            nameController,
          ),
          _buyerField(
            l10n.text('email'),
            l10n.text('email_hint'),
            emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          _buyerField(
            l10n.text('phone_number'),
            l10n.text('phone_hint'),
            phoneController,
            keyboardType: TextInputType.phone,
          ),
          _buyerField(
            l10n.text('password'),
            l10n.text('minimum_password'),
            passwordController,
            obscureText: !showPassword,
            suffixIcon: _visibilityButton(
              showPassword,
              () => setState(() => showPassword = !showPassword),
            ),
          ),
          _buyerField(
            l10n.text('confirm_password'),
            l10n.text('minimum_password'),
            confirmController,
            obscureText: !showConfirmPassword,
            suffixIcon: _visibilityButton(
              showConfirmPassword,
              () => setState(() => showConfirmPassword = !showConfirmPassword),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.text('account_activation'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 24),
          _PdfButton(
            label: l10n.text('create_buyer_account'),
            onPressed: _register,
          ),
        ],
      ),
    );
  }

  Widget _buyerField(
    String label,
    String hint,
    TextEditingController controller, {
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PdfLabel(label),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            decoration: InputDecoration(hintText: hint, suffixIcon: suffixIcon),
          ),
        ],
      ),
    );
  }

  Widget _visibilityButton(bool visible, VoidCallback onPressed) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(
        visible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
      ),
    );
  }
}

class CommunityPartnershipScreen extends StatelessWidget {
  const CommunityPartnershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final steps = [
      l10n.text('step_contact'),
      l10n.text('step_evaluation'),
      l10n.text('step_account'),
      l10n.text('step_activation'),
    ];
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        backgroundColor: AppColors.pdfBackground,
        title: Text(l10n.text('community_partnership')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.handshake_outlined,
            size: 72,
            color: AppColors.pdfOrange,
          ),
          const SizedBox(height: 18),
          Text(
            l10n.text('community_account_created'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.text('community_partnership_description'),
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 28),
          Text(
            l10n.text('partnership_steps'),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ...steps.asMap().entries.map(
            (entry) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: AppColors.pdfOrange,
                child: Text(
                  '${entry.key + 1}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(entry.value),
            ),
          ),
          const SizedBox(height: 18),
          _PdfButton(
            label: l10n.text('contact_resqfood_team'),
            onPressed: () => _message(context, l10n.text('contact_sent')),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const CommunityPartnershipStatusScreen(),
              ),
            ),
            child: Text(l10n.text('view_partnership_status')),
          ),
        ],
      ),
    );
  }
}

class CommunityPartnershipStatusScreen extends StatelessWidget {
  const CommunityPartnershipStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        backgroundColor: AppColors.pdfBackground,
        title: Text(l10n.text('partnership_status')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _PartnershipStatusCard(
            icon: Icons.hourglass_top_rounded,
            title: l10n.text('partnership_under_review'),
            color: AppColors.pdfOrange,
          ),
          const SizedBox(height: 14),
          _PartnershipStatusCard(
            icon: Icons.check_circle_outline_rounded,
            title: l10n.text('partnership_approved'),
            color: Colors.green,
          ),
          const SizedBox(height: 14),
          _PartnershipStatusCard(
            icon: Icons.info_outline_rounded,
            title: l10n.text('partnership_not_approved'),
            color: AppColors.pdfMuted,
          ),
        ],
      ),
    );
  }
}

class _PartnershipStatusCard extends StatelessWidget {
  const _PartnershipStatusCard({
    required this.icon,
    required this.title,
    required this.color,
  });

  final IconData icon;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, color: color, size: 30),
        title: Text(title),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final storeNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final addressController = TextEditingController();
  final operationalHoursController = TextEditingController();

  int step = 0;
  bool showPassword = false;
  bool showConfirmPassword = false;
  bool agreedToPolicies = false;
  String foodCategory = '';
  String operationalHours = '';

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    storeNameController.dispose();
    descriptionController.dispose();
    addressController.dispose();
    operationalHoursController.dispose();
    super.dispose();
  }

  void _continue() {
    final l10n = context.l10n;
    if (step == 0 &&
        (fullNameController.text.trim().isEmpty ||
            phoneController.text.trim().isEmpty ||
            passwordController.text.isEmpty ||
            confirmPasswordController.text.isEmpty)) {
      _message(context, l10n.text('complete_required_data'));
      return;
    }
    if (step == 0 &&
        passwordController.text != confirmPasswordController.text) {
      _message(context, l10n.text('password_not_match'));
      return;
    }
    if (step == 1 &&
        (storeNameController.text.trim().isEmpty ||
            descriptionController.text.trim().isEmpty ||
            addressController.text.trim().isEmpty ||
            foodCategory.isEmpty ||
            operationalHours.isEmpty)) {
      _message(context, l10n.text('complete_required_data'));
      return;
    }
    if (step == 2) {
      if (!agreedToPolicies) {
        _message(context, l10n.text('accept_policies'));
        return;
      }
      _message(context, l10n.text('registration_success'));
      Navigator.of(context).pop();
      return;
    }
    setState(() => step++);
  }

  void _showLogin() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                children: [
                  IconButton(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.zero,
                    onPressed: step == 0
                        ? _showLogin
                        : () => setState(() => step--),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    l10n
                        .text('register_step')
                        .replaceFirst('{step}', '${step + 1}'),
                    style: const TextStyle(color: AppColors.pdfMuted),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (step + 1) / 3,
                    minHeight: 4,
                    backgroundColor: AppColors.pdfBorder,
                    color: AppColors.pdfOrange,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 22),
                  if (step == 0) _buildPersonalIdentity(),
                  if (step == 1) _buildStoreInformation(),
                  if (step == 2) _buildPolicies(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                children: [
                  _PdfButton(
                    label: step == 2
                        ? l10n.text('agree_and_sign_up')
                        : l10n.text('continue'),
                    onPressed: _continue,
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: _showLogin,
                    child: Text.rich(
                      TextSpan(
                        text: l10n.text('already_have_account'),
                        style: TextStyle(color: AppColors.pdfText),
                        children: [
                          TextSpan(
                            text: l10n.text('login'),
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPersonalIdentity() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.text('personal_identity'),
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.text('personal_identity_subtitle'),
          style: TextStyle(color: AppColors.pdfMuted),
        ),
        const SizedBox(height: 24),
        _registerField(
          l10n.text('full_name'),
          'John Grisham',
          fullNameController,
        ),
        _registerField(
          l10n.text('phone_number'),
          '0812 3456 7890',
          phoneController,
          keyboardType: TextInputType.phone,
        ),
        _registerField(
          l10n.text('password'),
          l10n.text('enter_password'),
          passwordController,
          obscureText: !showPassword,
          suffixIcon: IconButton(
            onPressed: () => setState(() => showPassword = !showPassword),
            icon: Icon(
              showPassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
          ),
        ),
        _registerField(
          l10n.text('confirm_password'),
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

  Widget _buildStoreInformation() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.text('store_information'),
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.text('store_information_subtitle'),
          style: TextStyle(color: AppColors.pdfMuted),
        ),
        const SizedBox(height: 24),
        _registerField(
          l10n.text('store_name'),
          'Toko ResQFood',
          storeNameController,
        ),
        _registerField(
          l10n.text('description'),
          'Tell us briefly about your store...',
          descriptionController,
          maxLines: 3,
        ),
        _registerField(
          l10n.text('business_address'),
          'Jl. Pajajaran No. 10',
          addressController,
        ),
        _PdfLabel(l10n.text('food_category')),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: foodCategory.isEmpty ? null : foodCategory,
          hint: Text(l10n.text('select_food_category')),
          items: const [
            DropdownMenuItem(
              value: 'Bakery & Pastry',
              child: Text('Bakery & Pastry'),
            ),
            DropdownMenuItem(value: 'Restaurant', child: Text('Restaurant')),
            DropdownMenuItem(value: 'Beverage', child: Text('Beverage')),
          ],
          onChanged: (value) => setState(() => foodCategory = value ?? ''),
        ),
        const SizedBox(height: 16),
        _PdfLabel(l10n.text('operational_hours')),
        const SizedBox(height: 8),
        TextFormField(
          readOnly: true,
          onTap: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: const TimeOfDay(hour: 9, minute: 0),
            );
            if (picked != null && mounted) {
              setState(() {
                operationalHours = picked.format(context);
                operationalHoursController.text = operationalHours;
              });
            }
          },
          controller: operationalHoursController,
          decoration: const InputDecoration(
            hintText: '09:00 - 20:00',
            suffixIcon: Icon(Icons.access_time_outlined),
          ),
        ),
      ],
    );
  }

  Widget _buildPolicies() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.text('policies_consent'),
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.text('policies_subtitle'),
          style: TextStyle(color: AppColors.pdfMuted),
        ),
        const SizedBox(height: 24),
        const Text(
          'Last Updated: 10/08/2026',
          style: TextStyle(color: AppColors.pdfMuted),
        ),
        const SizedBox(height: 22),
        _policySection(
          'Privacy Policy',
          'ResQFood does not sell your personal data. Some information, such as store and product details, may be shown to other users when needed for app features. Private information will not be publicly displayed unless necessary.',
        ),
        const SizedBox(height: 22),
        _policySection(
          'Terms & Conditions',
          'Store owners are responsible for providing food that matches the listed information. Users should check the food before consuming it. Do not consume food if it appears unsafe, damaged, spoiled, or unusual.',
        ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: agreedToPolicies,
              onChanged: (value) =>
                  setState(() => agreedToPolicies = value ?? false),
              fillColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? AppColors.pdfText
                    : Colors.white,
              ),
              side: const BorderSide(color: AppColors.pdfBorder),
            ),
            const Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 11),
                child: Text(
                  "I have read and agree to ResQFood's Privacy Policy and Terms & Conditions.",
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _policySection(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(color: AppColors.pdfMuted, height: 1.4),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => PolicyDetailScreen(documentTitle: title),
            ),
          ),
          child: const Row(
            children: [
              Text('Read more', style: TextStyle(fontWeight: FontWeight.w600)),
              Spacer(),
              Icon(Icons.arrow_forward, size: 20),
            ],
          ),
        ),
      ],
    );
  }

  Widget _registerField(
    String label,
    String hint,
    TextEditingController controller, {
    TextInputType? keyboardType,
    bool obscureText = false,
    int maxLines = 1,
    Widget? suffixIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PdfLabel(label),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            maxLines: obscureText ? 1 : maxLines,
            decoration: InputDecoration(hintText: hint, suffixIcon: suffixIcon),
          ),
        ],
      ),
    );
  }
}

class PolicyDetailScreen extends StatelessWidget {
  const PolicyDetailScreen({required this.documentTitle, super.key});

  final String documentTitle;

  bool get isPrivacyPolicy => documentTitle == 'Privacy Policy';

  @override
  Widget build(BuildContext context) {
    final sections = isPrivacyPolicy
        ? _privacyPolicySections
        : _termsAndConditionsSections;

    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        backgroundColor: AppColors.pdfBackground,
        surfaceTintColor: Colors.transparent,
        title: Text(documentTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            'For UMKM / Store Owners',
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 8),
          const Text(
            'Last Updated: November 8, 2026',
            style: TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 24),
          ...sections.map(
            (section) => Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: _PolicyDetailSection(section: section),
            ),
          ),
          if (isPrivacyPolicy)
            const Text(
              'ResQFood Support Team\nEmail: resqfood@gmail.com',
              style: TextStyle(height: 1.45),
            )
          else
            const Text(
              'ResQFood Support Team\nEmail: resqfood@gmail.com',
              style: TextStyle(height: 1.45),
            ),
        ],
      ),
    );
  }
}

class _PolicyDetailSection extends StatelessWidget {
  const _PolicyDetailSection({required this.section});

  final _PolicySectionData section;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          section.title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        ...section.paragraphs.map(
          (paragraph) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              paragraph,
              style: const TextStyle(color: AppColors.pdfMuted, height: 1.45),
            ),
          ),
        ),
      ],
    );
  }
}

class _PolicySectionData {
  const _PolicySectionData(this.title, this.paragraphs);

  final String title;
  final List<String> paragraphs;
}

const _privacyPolicySections = [
  _PolicySectionData('1. Introduction', [
    'ResQFood is a digital platform designed to help Micro, Small, and Medium Enterprises (MSMEs/UMKM) manage food surplus, reduce food waste, and connect with customers who are interested in purchasing surplus food products.',
    'This Privacy Policy explains how ResQFood collects, uses, stores, processes, and protects your personal and business information when you register and use the platform as a Store Owner.',
    'By creating an UMKM account, you acknowledge that you have read and understood this Privacy Policy.',
  ]),
  _PolicySectionData('2. Information We Collect', [
    'Personal Information\n• Full name of the store owner or account administrator.\n• Email address and phone number.\n• Login credentials and account authentication information.',
    'Business Information\n• Store or business name.\n• Business address and location.\n• Business category and description.\n• Store profile picture, logo, and other business-related information.\n• Business identification or supporting documents, if requested.',
    'Operational Information\n• Daily production and sales records.\n• Product inventory and stock availability.\n• Product names, descriptions, quantities, and prices.\n• Food surplus records and product expiration information.\n• Production recommendations and operational history.',
    'Technical Information\n• Device type and operating system.\n• Application usage and activity logs.\n• Technical diagnostics and error reports.',
  ]),
  _PolicySectionData('3. How We Use Your Information', [
    'ResQFood uses collected information for the following purposes:\n• To create, verify, and manage your UMKM account.\n• To display your store profile and available products to customers.\n• To manage product listings, food surplus, and inventory.\n• To record production, sales, and operational activities.\n• To provide production recommendations based on available business data.\n• To improve food surplus management and reduce food waste.\n• To communicate important account updates and platform notifications.\n• To maintain application security and prevent fraudulent activities.\n• To improve the overall performance and functionality of ResQFood.',
  ]),
  _PolicySectionData('4. Information Sharing and Disclosure', [
    'ResQFood does not sell your personal data to third parties.',
    'With Customers: Your public store information, product listings, prices, product descriptions, and store location may be displayed to customers to support product discovery and transactions.',
    'With Platform Service Providers: We may share necessary information with trusted third-party service providers that support application hosting, database management, analytics, authentication, and other technical operations.',
    'For Legal Purposes: We may disclose relevant information when required by applicable laws, regulations, legal processes, or authorized government requests.',
    'With Your Permission: Information may be shared for other purposes when you have provided the necessary consent.',
    'Private operational records and account credentials are not intended to be publicly displayed.',
  ]),
  _PolicySectionData('5. Data Storage and Security', [
    'ResQFood applies reasonable technical and organizational measures to protect your information against unauthorized access, alteration, disclosure, loss, or misuse.',
    'These measures may include:\n• Secure account authentication.\n• Access restrictions for sensitive information.\n• Secure data transmission and storage practices.\n• Monitoring and maintenance of application systems.',
    'However, no electronic system or internet transmission can be guaranteed to be completely secure.',
  ]),
  _PolicySectionData('6. Data Retention', [
    'We retain your information for as long as necessary to provide our services, maintain operational records, fulfill legitimate business purposes, and comply with applicable legal obligations.',
    'When information is no longer required, we will take reasonable steps to delete, anonymize, or securely dispose of it in accordance with applicable regulations.',
  ]),
  _PolicySectionData('7. Your Privacy Rights', [
    'As a ResQFood user, you have the right to:\n• Access and review your personal information.\n• Request corrections to inaccurate or incomplete information.\n• Update your business profile and account details.\n• Request the deletion of personal information, subject to applicable legal requirements.\n• Withdraw consent where processing is based on consent.\n• Request information about how your personal data is processed.\n• Submit complaints regarding the handling of your personal information.',
    'To exercise these rights, you may contact the ResQFood support team.',
  ]),
  _PolicySectionData('8. Account and Data Responsibility', [
    'You are responsible for maintaining the confidentiality of your login credentials and ensuring that information submitted through your account is accurate and up to date.',
    'If you suspect unauthorized access to your account, you should notify the ResQFood team as soon as possible. You should not share your account credentials with unauthorized individuals.',
  ]),
  _PolicySectionData('9. Changes to This Privacy Policy', [
    'ResQFood may update this Privacy Policy from time to time to reflect changes in platform functionality, operational practices, or applicable regulations.',
    'Any significant changes will be communicated through the application or other appropriate communication channels.',
    'Continued use of ResQFood after the updated policy becomes effective will be subject to the revised terms, with consent obtained again where required by law.',
  ]),
  _PolicySectionData('10. Contact Us', [
    'If you have questions, concerns, or requests regarding this Privacy Policy or your personal information, please contact:',
  ]),
];

const _termsAndConditionsSections = [
  _PolicySectionData('1. Introduction', [
    'Welcome to ResQFood. These Terms & Conditions govern your access to and use of ResQFood as an UMKM Store Owner.',
    'ResQFood provides a digital platform that helps businesses manage food production, inventory, sales, and surplus food products while connecting businesses with customers and supporting efforts to reduce food waste.',
    'By registering and using ResQFood, you agree to comply with these Terms & Conditions.',
  ]),
  _PolicySectionData('2. Account Registration', [
    'To use ResQFood as a Store Owner, you must:\n• Provide accurate and complete registration information.\n• Use a valid email address and active phone number.\n• Provide truthful business information.\n• Maintain the confidentiality of your account credentials.\n• Keep your account information updated.\n• Use the platform only for legitimate business purposes.',
    'You are responsible for all activities conducted through your account. ResQFood reserves the right to restrict, suspend, or terminate accounts that contain false information or violate these Terms & Conditions.',
  ]),
  _PolicySectionData('3. Store Owner Responsibilities', [
    'As an UMKM Store Owner, you are responsible for:\n• Ensuring that your store information is accurate and up to date.\n• Providing clear and truthful product descriptions.\n• Maintaining accurate inventory and product availability.\n• Recording production and sales information correctly.\n• Updating product listings when stock or availability changes.\n• Responding appropriately to customer inquiries and orders.\n• Complying with applicable business, food safety, and consumer protection regulations.',
    'You must not use ResQFood to distribute misleading information, fraudulent listings, or products that violate applicable laws.',
  ]),
  _PolicySectionData('4. Product Information and Food Safety', [
    'Store Owners are fully responsible for the accuracy and safety of the food products they list on ResQFood.',
    'You must ensure that:\n• All listed products are safe and suitable for consumption.\n• Products are stored and handled under appropriate conditions.\n• Product descriptions accurately reflect the actual condition of the food.\n• Ingredients and relevant allergen information are disclosed where applicable.\n• Production dates, expiration dates, and consumption recommendations are accurate where applicable.\n• Products that are spoiled, contaminated, damaged, or otherwise unsafe are not offered for sale.\n• Any applicable food safety and labeling requirements are followed.',
    'Food surplus products must remain suitable for consumption and must never be listed solely because they are nearing expiration if their safety or quality can no longer be guaranteed. ResQFood encourages responsible food surplus management but does not authorize the sale of unsafe or unsuitable food.',
  ]),
  _PolicySectionData('5. Production and Inventory Management', [
    'ResQFood may provide features that allow Store Owners to record production, monitor inventory, manage sales, and track food surplus.',
    'You acknowledge that:\n• Operational records should reflect actual business activities.\n• Inventory quantities must be updated regularly.\n• Production and sales data should be entered accurately.\n• You are responsible for reviewing and correcting inaccurate records.\n• Historical operational data may be used to support business insights and production recommendations.',
    'You remain responsible for business decisions made using the information available in the application.',
  ]),
  _PolicySectionData('6. Production Recommendations', [
    'ResQFood may provide production recommendations based on available operational data, sales history, inventory information, and other relevant factors. These recommendations are intended to assist business planning and reduce potential food surplus.',
    'Recommendations are provided as decision-support information and are not guaranteed to produce accurate sales forecasts or business outcomes. Actual production decisions remain the responsibility of the Store Owner.',
    'Store Owners should consider market conditions, ingredient availability, customer demand, and other relevant factors before implementing recommendations. ResQFood is not responsible for business losses resulting solely from decisions made based on automated recommendations without appropriate independent consideration.',
  ]),
  _PolicySectionData('7. Product Listings and Transactions', [
    'Store Owners are responsible for ensuring that all products listed on ResQFood are available and accurately described.',
    'When participating in transactions through the platform, you agree to:\n• Honor the product information and prices displayed at the time of the transaction.\n• Provide products that match the descriptions and conditions presented.\n• Follow the applicable order confirmation and fulfillment procedures.\n• Communicate relevant product or availability changes to customers.\n• Handle customer complaints and transaction issues fairly and responsibly.',
    'Any applicable payment, pickup, delivery, cancellation, or refund procedures will follow the specific policies and features provided by ResQFood.',
  ]),
  _PolicySectionData('8. Prohibited Activities', [
    'Store Owners must not:\n• Upload false, misleading, or deceptive business information.\n• Offer expired, spoiled, contaminated, or unsafe food products.\n• Manipulate product prices or inventory information to mislead customers.\n• Use ResQFood for illegal business activities.\n• Access or attempt to access another user’s account without authorization.\n• Misuse customer information or disclose it without a valid purpose or legal basis.\n• Upload malicious files or attempt to disrupt platform operations.\n• Use the platform to distribute unauthorized or harmful content.',
    'Violations may result in warnings, listing removal, account suspension, or permanent account termination.',
  ]),
  _PolicySectionData('9. Platform Availability and Limitations', [
    'ResQFood aims to provide reliable access to its services. However, temporary interruptions may occur due to scheduled maintenance, technical issues or system failures, internet connectivity problems, third-party service disruptions, security incidents, or circumstances beyond our reasonable control.',
    'ResQFood may modify, update, or discontinue certain features to improve the platform or maintain service quality. Where reasonably possible, important changes will be communicated to users.',
  ]),
  _PolicySectionData('10. Intellectual Property', [
    'All ResQFood platform elements, including its branding, logos, interface designs, application content, and software components, are protected by applicable intellectual property laws.',
    'You may not copy, modify, distribute, or commercially exploit ResQFood’s intellectual property without prior authorization.',
    'Store Owners retain their rights to the original business content, product photographs, and information they upload. By submitting such content, you grant ResQFood permission to use, display, and process it as necessary to operate, maintain, and promote relevant platform services.',
    'You must ensure that any content you upload does not infringe the rights of other parties.',
  ]),
  _PolicySectionData('11. Account Suspension and Termination', [
    'ResQFood may restrict, suspend, or terminate an account if the Store Owner violates these Terms & Conditions, uses the account for fraudulent or unlawful activities, repeatedly provides inaccurate or misleading information, lists unsafe or prohibited products, or creates security risks or harm to other users.',
    'Store Owners may request account deactivation or deletion through the available account settings or by contacting ResQFood support. Certain records may be retained where required by applicable laws or necessary to resolve outstanding transactions and disputes.',
  ]),
  _PolicySectionData('12. Limitation of Responsibility', [
    'ResQFood operates as a digital platform to support UMKM operations and facilitate connections between Store Owners and customers.',
    'Unless expressly stated otherwise, ResQFood does not manufacture, prepare, package, or directly inspect every food product listed by Store Owners.',
    'Store Owners remain responsible for their business operations, product quality, food safety, and compliance with applicable regulations.',
    'Nothing in these Terms & Conditions is intended to exclude or limit any rights or responsibilities that cannot legally be excluded or limited under applicable law.',
  ]),
  _PolicySectionData('13. Dispute Resolution', [
    'Any disputes arising from the use of ResQFood should initially be addressed through good-faith communication between the relevant parties.',
    'If a resolution cannot be reached, the dispute may be handled through the applicable dispute resolution mechanisms under Indonesian law. These Terms & Conditions are governed by the laws of the Republic of Indonesia.',
  ]),
  _PolicySectionData('14. Changes to These Terms & Conditions', [
    'ResQFood reserves the right to revise these Terms & Conditions when necessary to reflect changes in platform features, business operations, or applicable regulations.',
    'Users will be informed of significant changes through the application or other appropriate communication channels. Where required, users may be asked to review and accept the revised Terms & Conditions before continuing to use certain services.',
  ]),
  _PolicySectionData('15. Contact Information', [
    'For questions, complaints, or assistance regarding these Terms & Conditions, please contact:',
  ]),
  _PolicySectionData('Agreement', [
    'By selecting "I Agree & Sign Up", you confirm that you have read and understood the ResQFood Privacy Policy and agree to comply with the Terms & Conditions applicable to UMKM Store Owners.',
  ]),
];

class UmkmHomeScreen extends StatefulWidget {
  const UmkmHomeScreen({super.key});

  @override
  State<UmkmHomeScreen> createState() => _UmkmHomeScreenState();
}

class _UmkmHomeScreenState extends State<UmkmHomeScreen> {
  int selectedIndex = 0;
  final tabs = const ['Home', 'Production', 'Sales', 'Rescue', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            _DashboardPage(
              onGoToProduction: () => setState(() => selectedIndex = 1),
            ),
            const _ProductionPage(),
            const _SalesPage(),
            const _RescuePage(),
            const _ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: _PdfNavigationBar(
        selectedIndex: selectedIndex,
        onSelected: (index) => setState(() => selectedIndex = index),
      ),
    );
  }
}

class _DashboardPage extends StatelessWidget {
  const _DashboardPage({super.key, this.onGoToProduction});

  final VoidCallback? onGoToProduction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 21,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.bakery_dining_outlined,
                color: AppColors.pdfOrange,
                size: 24,
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sweet Crumbs',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Bogor, Indonesia',
                    style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
                  ),
                ],
              ),
            ),
            _RoundIcon(
              icon: Icons.notifications_none_rounded,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const _NotificationsPage()),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          l10n.text('good_afternoon'),
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w500),
        ),
        Text(
          l10n.text('bakery_update'),
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: l10n.text('search'),
                  prefixIcon: const Icon(Icons.search, size: 21),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: .7),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const _RoundIcon(icon: Icons.tune_rounded),
          ],
        ),
        const SizedBox(height: 22),
        _DashboardHeader(
          title: l10n.text('todays_overview'),
          action: l10n.text('view_detail'),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _OverviewCard(
                icon: Icons.bar_chart_rounded,
                value: '65 pcs',
                label: l10n.text('produced'),
                color: Color(0xFFE6F0FF),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _OverviewCard(
                icon: Icons.shopping_cart_outlined,
                value: '53 pcs',
                label: l10n.text('sold'),
                color: Color(0xFFE4FAF1),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _OverviewCard(
                icon: Icons.receipt_long_outlined,
                value: '12 pcs',
                label: l10n.text('remaining'),
                color: Color(0xFFFFEEE8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _DashboardHeader(
          title: 'Rekomendasi Produksi Cerdas',
          action: 'Lihat Semua',
          onTap: onGoToProduction,
        ),
        const SizedBox(height: 10),
        _DashboardRecommendationBanner(
          productName: 'Choco Croissant',
          recommendedQty: 28,
          category: 'Pastry',
          reason: 'Estimasi berbasis tren harian & histori surplus untuk meminimalkan food waste.',
          onTap: onGoToProduction,
        ),
        const SizedBox(height: 22),
        _DashboardHeader(
          title: l10n.text('food_rescue'),
          action: l10n.text('view_all'),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _FoodCard(
                title: 'Choco Croissant',
                quantity: '5 pcs',
                time: '${l10n.text('made_at')} 9:00',
                color: const Color(0xFFF4D2B0),
                icon: Icons.bakery_dining,
                onTap: () => _message(context, 'Choco Croissant dipilih'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _FoodCard(
                title: 'Raspberry Danish',
                quantity: '2 pcs',
                time: '${l10n.text('made_at')} 9:00',
                color: const Color(0xFFFFD3C4),
                icon: Icons.cookie_outlined,
                onTap: () => _message(context, 'Raspberry Danish dipilih'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ProductionPage extends StatefulWidget {
  const _ProductionPage();

  @override
  State<_ProductionPage> createState() => _ProductionPageState();
}

class _ProductionPageState extends State<_ProductionPage> {
  final productApi = ProductionProductApi();
  final productionApi = ProductionApi();
  List<ProductionProduct> products = [];
  List<ProductionPlan> productions = [];
  bool loadingProducts = true;
  bool loadingProductions = true;

  static final _defaultMockProducts = [
    ProductionProduct(
      id: 'prod-1',
      productName: 'Choco Croissant',
      description: 'Freshly baked flaky chocolate croissant.',
      category: 'Pastry',
      initialPrice: 18000,
    ),
    ProductionProduct(
      id: 'prod-2',
      productName: 'Raspberry Danish',
      description: 'Crisp pastry with sweet raspberry filling.',
      category: 'Pastry',
      initialPrice: 22000,
    ),
    ProductionProduct(
      id: 'prod-3',
      productName: 'Butter Croissant Classic',
      description: 'Golden buttery classic French pastry.',
      category: 'Pastry',
      initialPrice: 15000,
    ),
  ];

  static final _defaultMockProductions = [
    ProductionPlan(
      id: 'plan-1',
      productId: 'prod-1',
      productName: 'Choco Croissant',
      quantity: 28,
      productionDate: DateTime.now().toIso8601String().substring(0, 10),
      productionTime: '08:00',
    ),
    ProductionPlan(
      id: 'plan-2',
      productId: 'prod-2',
      productName: 'Raspberry Danish',
      quantity: 18,
      productionDate: DateTime.now().toIso8601String().substring(0, 10),
      productionTime: '08:30',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _loadProductions();
  }

  Future<void> _loadProducts() async {
    try {
      final loaded = await productApi.index();
      if (mounted) {
        setState(() {
          products = loaded.isNotEmpty ? loaded : _defaultMockProducts;
          loadingProducts = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          products = _defaultMockProducts;
          loadingProducts = false;
        });
      }
    }
  }

  Future<void> _loadProductions() async {
    try {
      final loaded = await productionApi.index();
      if (mounted) {
        setState(() {
          productions = loaded.isNotEmpty ? loaded : _defaultMockProductions;
          loadingProductions = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          productions = _defaultMockProductions;
          loadingProductions = false;
        });
      }
    }
  }

  Future<void> _createProduction(String productId, int quantity, String date, String time) async {
    final product = products.firstWhere(
      (item) => item.id == productId,
      orElse: () => products.first,
    );
    try {
      final created = await productionApi.create(ProductionPlan(
        id: '',
        productId: productId,
        productName: product.productName,
        quantity: quantity,
        productionDate: date,
        productionTime: time,
      ));
      if (mounted) setState(() => productions = [created, ...productions]);
    } catch (_) {
      final localPlan = ProductionPlan(
        id: 'plan-${DateTime.now().millisecondsSinceEpoch}',
        productId: productId,
        productName: product.productName,
        quantity: quantity,
        productionDate: date,
        productionTime: time,
      );
      if (mounted) setState(() => productions = [localPlan, ...productions]);
    }
  }

  @override
  Widget build(BuildContext context) => _ProductionDashboard(
    products: products,
    productions: productions,
    loading: loadingProducts || loadingProductions,
    onProductionChanged: _loadProductions,
    onProductChanged: _loadProducts,
    onStartProduction: () => Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _StartProductionPage(
        products: products,
        productions: productions,
        onSubmit: _createProduction,
      ),
    )).then((_) => _loadProductions()),
    onStartWithRecommendation: (product, qty) => Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _StartProductionPage(
        products: products,
        productions: productions,
        initialProductId: product.id,
        initialQuantity: qty,
        onSubmit: _createProduction,
      ),
    )).then((_) => _loadProductions()),
    onViewAll: () => Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _AddProductPage(api: productApi, onCreated: _loadProducts),
    )),
  );
}

class _ProductionDashboard extends StatelessWidget {
  const _ProductionDashboard(
    {
      required this.onStartProduction, 
      required this.onViewAll, 
      required this.onProductionChanged, 
      required this.onProductChanged, 
      required this.products, 
      required this.productions, 
      required this.loading,
      this.onStartWithRecommendation,
    }
  );

  final VoidCallback onStartProduction;
  final VoidCallback onViewAll;
  final VoidCallback onProductionChanged;
  final VoidCallback onProductChanged;
  final List<ProductionProduct> products;
  final List<ProductionPlan> productions;
  final bool loading;
  final void Function(ProductionProduct product, int quantity)? onStartWithRecommendation;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListView(
      padding: const EdgeInsets.fromLTRB(15, 18, 15, 100),
      children: [
        Text(
          l10n.text('monitor_production'), 
          style: const TextStyle(
            fontSize: 24, 
            fontWeight: FontWeight.w500
          )
        ),
        const SizedBox(height: 18),
        _ProductionActionButton(
          icon: Icons.add, 
          label: l10n.text('start_new_production'), 
          onPressed: onStartProduction
        ),
        const SizedBox(height: 18),
        _ProductionRecommendationCard(
          products: products,
          productions: productions,
          onApply: (product, qty) {
            if (onStartWithRecommendation != null) {
              onStartWithRecommendation!(product, qty);
            } else {
              onStartProduction();
            }
          },
        ),
        const SizedBox(height: 22),
        if (loading) const Center(child: CircularProgressIndicator())
        else if (productions.isEmpty) const Text('Belum ada produksi.'),
        if (productions.isNotEmpty) SizedBox(
          height: 368,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: productions.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (_, index) => _ProductionStatusCard(production: productions[index], products: products, onChanged: onProductionChanged),
          ),
        ),
        const SizedBox(height: 20),
        Row(children: [
          Text(
            l10n.text('product'), 
            style: const TextStyle(
              fontSize: 20, 
              fontWeight: FontWeight.w500
            )
          ),
          const Spacer(),
          TextButton(
            onPressed: onViewAll, 
            child: Text(
              l10n.text('add_new_product'), 
              style: const TextStyle(
                color: AppColors.pdfMuted
              )
            )
          ),
        ]),
        const SizedBox(height: 4),
        if (products.isNotEmpty) GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            crossAxisSpacing: 10, 
            mainAxisSpacing: 10, 
            childAspectRatio: .86
          ),
          itemBuilder: (_, index) => _ProductTile(product: products[index], onChanged: onProductChanged),
        ),
      ],
    );
  }
}

class _ProductionRecommendationCard extends StatefulWidget {
  const _ProductionRecommendationCard({
    required this.products,
    required this.productions,
    required this.onApply,
  });

  final List<ProductionProduct> products;
  final List<ProductionPlan> productions;
  final void Function(ProductionProduct product, int quantity) onApply;

  @override
  State<_ProductionRecommendationCard> createState() =>
      _ProductionRecommendationCardState();
}

class _ProductionRecommendationCardState
    extends State<_ProductionRecommendationCard> {
  int _selectedProductIndex = 0;

  @override
  Widget build(BuildContext context) {
    final effectiveProducts = widget.products.isNotEmpty
        ? widget.products
        : _ProductionPageState._defaultMockProducts;

    if (_selectedProductIndex >= effectiveProducts.length) {
      _selectedProductIndex = 0;
    }
    final product = effectiveProducts[_selectedProductIndex];
    final recQty = ProductionRecommendationService.calculateRecommendation(
      product: product,
      history: widget.productions,
    );
    final reason = ProductionRecommendationService.getRecommendationReason(
      product: product,
      history: widget.productions,
    );
    final isMlReady = ProductionRecommendationService.isModelTrained(
      productId: product.id,
      history: widget.productions,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFBBF7D0), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Color(0xFF16A34A),
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rekomendasi Jumlah Produksi',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    Text(
                      isMlReady
                          ? 'Model Machine Learning (Aktif)'
                          : 'Model Forecasting (Cold-Start Heuristic)',
                      style: TextStyle(
                        fontSize: 11,
                        color: isMlReady ? const Color(0xFF16A34A) : AppColors.pdfMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (effectiveProducts.length > 1) ...[
            SizedBox(
              height: 34,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: effectiveProducts.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedProductIndex;
                  return ChoiceChip(
                    label: Text(
                      effectiveProducts[index].productName,
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: const Color(0xFF16A34A),
                    backgroundColor: const Color(0xFFF3F4F6),
                    showCheckmark: false,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _selectedProductIndex = index);
                      }
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
          ],
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.productName,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reason,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.pdfMuted,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$recQty',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF16A34A),
                      ),
                    ),
                    const Text(
                      'pcs disarankan',
                      style: TextStyle(fontSize: 10, color: AppColors.pdfMuted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16A34A),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => widget.onApply(product, recQty),
              icon: const Icon(Icons.playlist_add_check, size: 18),
              label: Text('Terapkan Rekomendasi ($recQty pcs)'),
            ),
          ),
        ],
      ),
    );
  }
}
class _ProductionStatusCard extends StatelessWidget {
  const _ProductionStatusCard(
    {
      required this.production, 
      required this.products, 
      required this.onChanged
    }
  );

  final ProductionPlan production;
  final List<ProductionProduct> products;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(24),
    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _ProductionDetailPage(production: production, products: products))).then((_) => onChanged()),
    child: Container(
      width: 260,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(24)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          Text(
            production.productName, 
            style: const TextStyle(
              fontSize: 18, 
              fontWeight: FontWeight.w500
            ), 
            maxLines: 1, 
            overflow: TextOverflow.ellipsis
          ),
          const SizedBox(height: 4),
          Text(
            '${production.quantity} pcs', 
            style: const TextStyle(
              color: AppColors.pdfMuted
            )
          ),
          const Expanded(
            child: Center(
              child: Icon(
                Icons.bakery_dining_outlined, 
                size: 130, 
                color: AppColors.pdfOrange
              )
            )
          ),
          Text(
            'ID ${production.id}', 
            style: const TextStyle(
              color: AppColors.pdfMuted, 
              fontSize: 12
            )
          ),
          Text(
            '${production.productionDate}  ${production.productionTime}', 
            style: const TextStyle(
              fontSize: 12
            )
          ),
        ]
      ),
    ),
  );
}

class _ProductionDetailPage extends StatefulWidget {
  const _ProductionDetailPage({required this.production, required this.products});
  final ProductionPlan production;
  final List<ProductionProduct> products;
  @override State<_ProductionDetailPage> createState() => _ProductionDetailPageState();
}

class _ProductionDetailPageState extends State<_ProductionDetailPage> {
  final api = ProductionApi();
  late String productId = widget.production.productId;
  late final quantity = TextEditingController(text: widget.production.quantity.toString());
  late final date = TextEditingController(text: widget.production.productionDate);
  late final time = TextEditingController(text: widget.production.productionTime);
  List<ProductionProduct> get products => widget.products;
  bool saving = false;

  @override
  void dispose() { quantity.dispose(); date.dispose(); time.dispose(); super.dispose(); }

  Future<void> _update() async {
    final value = int.tryParse(quantity.text.trim());
    if (value == null || value < 1 || date.text.trim().isEmpty || time.text.trim().isEmpty) {
      _message(context, 'Lengkapi data produksi');
      return;
    }
    setState(() => saving = true);
    try {
      await api.update(ProductionPlan(id: widget.production.id, productId: productId, productName: products.where((p) => p.id == productId).map((p) => p.productName).firstOrNull ?? widget.production.productName, quantity: value, productionDate: date.text.trim(), productionTime: time.text.trim()));
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) { if (mounted) _message(context, 'Gagal memperbarui produksi'); }
    finally { if (mounted) setState(() => saving = false); }
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(title: const Text('Hapus produksi?'), content: const Text('Rencana produksi ini akan dihapus.'), actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus'))])) ?? false;
    if (!ok) return;
    try { await api.delete(widget.production.id); if (mounted) Navigator.of(context).pop(true); }
    catch (_) { if (mounted) _message(context, 'Gagal menghapus produksi'); }
  }

  @override
  Widget build(BuildContext context) => _ProductionFormPage(
    title: 'Detail Produksi',
    subtitle: 'Edit atau hapus produksi ${widget.production.id}.',
    button: saving ? 'Menyimpan...' : 'Simpan Perubahan',
    onSubmit: saving ? () {} : _update,
    children: [
      Text(widget.production.productName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      const SizedBox(height: 12),
      _WorkflowDropdown(label: context.l10n.text('product_to_produce'), value: products.where((p) => p.id == productId).map((p) => p.productName).firstOrNull ?? widget.production.productName, values: products.map((p) => p.productName).toList(), onChanged: (value) { final selected = products.where((p) => p.productName == value).firstOrNull; if (selected != null) setState(() => productId = selected.id); }),
      if (products.where((p) => p.id == productId).isNotEmpty) ...[
        Builder(builder: (context) {
          final prod = products.firstWhere((p) => p.id == productId);
          final rec = ProductionRecommendationService.calculateRecommendation(
            product: prod,
            history: const [],
          );
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: Color(0xFF16A34A), size: 16),
                const SizedBox(width: 6),
                Text(
                  'Estimasi rekomendasi produk ini: $rec pcs',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF15803D),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
      _WorkflowInput(label: context.l10n.text('production_quantity'), hint: '0', suffix: 'pcs', controller: quantity),
      _WorkflowInput(label: context.l10n.text('production_date'), hint: 'YYYY-MM-DD', controller: date),
      _WorkflowInput(label: context.l10n.text('production_time'), hint: 'HH:MM', controller: time),
      const SizedBox(height: 8),
      SizedBox(width: double.infinity, child: OutlinedButton.icon(onPressed: saving ? null : _delete, icon: const Icon(Icons.delete_outline), label: const Text('Hapus Produksi'))),
    ],
  );
}
class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.product, this.onChanged});
  final ProductionProduct product;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(22),
    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _ProductDetailPage(product: product))).then((_) => onChanged?.call()),
    child: Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Expanded(child: Center(child: Icon(Icons.bakery_dining_outlined, size: 88, color: AppColors.pdfOrange))),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Text(product.productName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: 8),
            Flexible(child: Text(product.category, style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.right)),
          ],
        ),
        const SizedBox(height: 5),
        Text(product.description, style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12, height: 1.25), maxLines: 2, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 6),
        Align(alignment: Alignment.centerRight, child: Text('Rp ${product.initialPrice}', style: const TextStyle(color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold))),
      ]),
    ),
  );
}
class _ProductionActionButton extends StatelessWidget {
  const _ProductionActionButton({
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 18),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.pdfText,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
        ),
      ),
    );
  }
}

class _ProductDetailPage extends StatefulWidget {
  const _ProductDetailPage({required this.product});
  final ProductionProduct product;
  @override State<_ProductDetailPage> createState()=>_ProductDetailPageState();
}

class _ProductDetailPageState extends State<_ProductDetailPage> {
  final api=ProductionProductApi();
  late final name=TextEditingController(text:widget.product.productName);
  late final description=TextEditingController(text:widget.product.description);
  late final price=TextEditingController(text:widget.product.initialPrice.toString());
  late String category=widget.product.category;
  XFile? selectedImage;
  bool saving=false;
  @override void dispose(){name.dispose();description.dispose();price.dispose();super.dispose();}
  Future<void> _pickImage() async {final picked=await ImagePicker().pickImage(source:ImageSource.gallery);if(mounted&&picked!=null)setState(()=>selectedImage=picked);}
  Future<void> _update() async {final value=int.tryParse(price.text.replaceAll('.', '').replaceAll(',', '').trim());if(name.text.trim().isEmpty||description.text.trim().isEmpty||value==null||value<0){_message(context,'Lengkapi data produk');return;}setState(()=>saving=true);try{await api.update(ProductionProduct(id:widget.product.id,productName:name.text.trim(),description:description.text.trim(),category:category,initialPrice:value,imagePath:selectedImage?.path??widget.product.imagePath));if(mounted)Navigator.of(context).pop(true);}catch(_){if(mounted)_message(context,'Gagal memperbarui produk');}finally{if(mounted)setState(()=>saving=false);}}
  Future<void> _delete() async {final ok=await showDialog<bool>(context:context,builder:(_)=>AlertDialog(title:const Text('Hapus produk?'),content:const Text('Data produk ini akan dihapus.'),actions:[TextButton(onPressed:()=>Navigator.pop(context,false),child:const Text('Batal')),FilledButton(onPressed:()=>Navigator.pop(context,true),child:const Text('Hapus'))]))??false;if(!ok)return;try{await api.delete(widget.product.id);if(mounted)Navigator.of(context).pop(true);}catch(_){if(mounted)_message(context,'Gagal menghapus produk');}}
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _ProductionFormPage(
      title: 'Detail Produk',
      subtitle: 'Edit atau hapus produk ${widget.product.id}.',
      button: saving ? 'Menyimpan...' : 'Simpan Perubahan',
      onSubmit: saving ? () {} : _update,
      children: [
        _PdfLabel(l10n.text('product_image')),
        const SizedBox(height: 8),
        Container(
          height: 100,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
          child: Center(
            child: FilledButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.file_upload_outlined, size: 18),
              label: Text(selectedImage?.name ?? l10n.text('upload_image')),
              style: FilledButton.styleFrom(backgroundColor: AppColors.pdfText, shape: const StadiumBorder()),
            ),
          ),
        ),
        const SizedBox(height: 16),
        _WorkflowInput(label: l10n.text('product_name'), hint: 'Nama produk', controller: name),
        _WorkflowInput(label: l10n.text('description'), hint: 'Deskripsi produk', maxLines: 3, controller: description),
        _WorkflowDropdown(label: l10n.text('category'), value: category, values: [l10n.text('pastry'), l10n.text('cake'), l10n.text('bread')], onChanged: (value) => setState(() => category = value)),
        _WorkflowInput(label: l10n.text('regular_price'), hint: '0', suffix: 'Rp', controller: price),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(onPressed: saving ? null : _delete, icon: const Icon(Icons.delete_outline), label: const Text('Hapus Produk')),
        ),
      ],
    );
  }
}
class _AddProductPage extends StatefulWidget {
  const _AddProductPage({required this.api, required this.onCreated});
  final ProductionProductApi api;
  final Future<void> Function() onCreated;
  @override State<_AddProductPage> createState()=>_AddProductPageState();
}

class _AddProductPageState extends State<_AddProductPage> {
  final nameController=TextEditingController();
  final descriptionController=TextEditingController();
  final priceController=TextEditingController();
  String category='select_product_category';
  XFile? selectedImage;
  bool saving=false;
  @override void dispose(){nameController.dispose();descriptionController.dispose();priceController.dispose();super.dispose();}
  Future<void> _pickImage() async { final picked=await ImagePicker().pickImage(source:ImageSource.gallery); if(mounted&&picked!=null)setState(()=>selectedImage=picked); }
  Future<void> _save() async {
    final l10n=context.l10n; final price=int.tryParse(priceController.text.replaceAll('.', '').replaceAll(',', '').trim());
    if(nameController.text.trim().isEmpty||descriptionController.text.trim().isEmpty||category==l10n.text('select_product_category')||price==null||price<0){_message(context,'Lengkapi data produk');return;}
    setState(()=>saving=true);
    try { await widget.api.create(ProductionProduct(id:'',productName:nameController.text.trim(),description:descriptionController.text.trim(),category:category,initialPrice:price,imagePath:selectedImage?.path)); await widget.onCreated(); if(mounted){_message(context,'Produk berhasil ditambahkan');Navigator.of(context).pop();} }
    catch(_){if(mounted)_message(context,'Gagal menambahkan produk');} finally {if(mounted)setState(()=>saving=false);}
  }
  @override Widget build(BuildContext context){final l10n=context.l10n;return _ProductionFormPage(title:l10n.text('add_new_product'),subtitle:l10n.text('add_product'),button:saving?'Menyimpan...':l10n.text('add_product'),onSubmit:saving?(){}:_save,children:[
    _PdfLabel(l10n.text('product_image')),const SizedBox(height:8),
    Container(height:140,decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(14)),child:Center(child:FilledButton.icon(onPressed:_pickImage,icon:const Icon(Icons.file_upload_outlined,size:18),label:Text(selectedImage==null?l10n.text('upload_image'):selectedImage!.name),style:FilledButton.styleFrom(backgroundColor:AppColors.pdfText,shape:const StadiumBorder())))),
    const SizedBox(height:16),
    _WorkflowInput(label:l10n.text('product_name'),hint:'Chocolate Croissant',controller:nameController),
    _WorkflowInput(label:l10n.text('description'),hint:'Describe your product ingredients, taste, and characteristics...',maxLines:3,controller:descriptionController),
    _WorkflowDropdown(label:l10n.text('category'),value:category== 'select_product_category'?l10n.text('select_product_category'):category,values:[l10n.text('select_product_category'),l10n.text('pastry'),l10n.text('cake'),l10n.text('bread')],onChanged:(value)=>setState(()=>category=value)),
    _WorkflowInput(label:l10n.text('regular_price'),hint:'0',suffix:'Rp',controller:priceController),
  ]);}
}
class _StartProductionPage extends StatefulWidget {
  const _StartProductionPage({
    super.key,
    required this.products,
    required this.onSubmit,
    this.productions = const [],
    this.initialProductId,
    this.initialQuantity,
  });

  final List<ProductionProduct> products;
  final List<ProductionPlan> productions;
  final String? initialProductId;
  final int? initialQuantity;
  final Future<void> Function(String productId, int quantity, String date, String time) onSubmit;

  @override
  State<_StartProductionPage> createState() => _StartProductionPageState();
}

class _StartProductionPageState extends State<_StartProductionPage> {
  late String? productId = widget.initialProductId ??
      (widget.products.isNotEmpty ? widget.products.first.id : null);
  late final quantity = TextEditingController(
    text: widget.initialQuantity != null ? widget.initialQuantity.toString() : '',
  );
  late final date = TextEditingController(
    text: DateTime.now().toIso8601String().substring(0, 10),
  );
  late final time = TextEditingController(
    text:
        '${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}',
  );
  bool saving = false;

  @override
  void dispose() {
    quantity.dispose();
    date.dispose();
    time.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final value = int.tryParse(quantity.text.trim());
    if (productId == null || value == null || value < 1 || date.text.trim().isEmpty || time.text.trim().isEmpty) {
      _message(context, 'Lengkapi produk, jumlah, tanggal, dan waktu produksi');
      return;
    }
    setState(() => saving = true);
    try {
      await widget.onSubmit(productId!, value, date.text.trim(), time.text.trim());
      if (mounted) {
        _message(context, 'Produksi berhasil dimulai');
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (mounted) _message(context, 'Gagal menyimpan produksi');
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final effectiveProducts = widget.products.isNotEmpty
        ? widget.products
        : _ProductionPageState._defaultMockProducts;

    final selectedProduct = effectiveProducts.where((p) => p.id == productId).firstOrNull ??
        effectiveProducts.firstOrNull;
    final selectedName = selectedProduct?.productName;
    if (productId == null && selectedProduct != null) {
      productId = selectedProduct.id;
    }

    int? recQty;
    String? recReason;
    if (selectedProduct != null) {
      recQty = ProductionRecommendationService.calculateRecommendation(
        product: selectedProduct,
        history: widget.productions,
      );
      recReason = ProductionRecommendationService.getRecommendationReason(
        product: selectedProduct,
        history: widget.productions,
      );
    }

    return _ProductionFormPage(
      title: l10n.text('start_new_production'),
      subtitle: l10n.text('production_plan_subtitle'),
      button: saving ? 'Menyimpan...' : l10n.text('start_production'),
      onSubmit: saving ? () {} : _save,
      children: [
        _WorkflowDropdown(
          label: l10n.text('product_to_produce'),
          value: selectedName ?? l10n.text('select_product'),
          values: [l10n.text('select_product'), ...effectiveProducts.map((p) => p.productName)],
          onChanged: (value) {
            final selected = effectiveProducts.where((p) => p.productName == value).firstOrNull;
            setState(() => productId = selected?.id);
          },
        ),
        if (selectedProduct != null && recQty != null && recReason != null) ...[
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              border: Border.all(color: const Color(0xFF86EFAC)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.auto_awesome, color: Color(0xFF16A34A), size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Rekomendasi Produksi: $recQty pcs',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF15803D),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  recReason,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF166534),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF15803D),
                      side: const BorderSide(color: Color(0xFF16A34A)),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      setState(() {
                        quantity.text = recQty.toString();
                      });
                    },
                    icon: const Icon(Icons.check, size: 16),
                    label: Text('Gunakan Rekomendasi ($recQty pcs)'),
                  ),
                ),
              ],
            ),
          ),
        ],
        _WorkflowInput(label: l10n.text('production_quantity'), hint: '0', suffix: 'pcs', controller: quantity),
        _WorkflowInput(label: l10n.text('production_date'), hint: 'YYYY-MM-DD', controller: date),
        _WorkflowInput(label: l10n.text('production_time'), hint: 'HH:MM', controller: time),
      ],
    );
  }
}
class _ProductionFormPage extends StatelessWidget {
  const _ProductionFormPage({
    required this.title,
    required this.subtitle,
    required this.button,
    required this.onSubmit,
    required this.children,
  });

  final String title;
  final String subtitle;
  final String button;
  final VoidCallback onSubmit;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                children: [
                  IconButton(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.pdfMuted,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ...children,
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: _ProductionActionButton(
                label: button,
                onPressed: onSubmit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SalesPage extends StatefulWidget {
  const _SalesPage();
  @override State<_SalesPage> createState() => _SalesPageState();
}

class _SalesPageState extends State<_SalesPage> {
  final saleApi = SurplusSaleApi();
  final productApi = ProductionProductApi();
  List<SurplusSale> sales = [];
  List<ProductionProduct> products = [];
  bool loading = true;
  @override void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    // Load products independently so a sales endpoint error does not empty
    // the product dropdown in the create-sales form.
    try {
      final loadedProducts = await productApi.index();
      if (mounted) setState(() => products = loadedProducts);
    } catch (_) {}
    try {
      final loadedSales = await saleApi.index();
      if (mounted) setState(() => sales = loadedSales);
    } catch (_) {}
    if (mounted) setState(() => loading = false);
  }
  @override Widget build(BuildContext context) => _SalesDashboard(sales: sales, products: products, loading: loading, onChanged: _load, onCreate: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _CreateSalePage(products: products, api: saleApi, onCreated: _load))));
}

class _SalesDashboard extends StatelessWidget {
  const _SalesDashboard({required this.sales, required this.products, required this.loading, required this.onChanged, required this.onCreate});
  final List<SurplusSale> sales;
  final List<ProductionProduct> products;
  final bool loading;
  final VoidCallback onChanged;
  final VoidCallback onCreate;
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(15, 18, 15, 100), children: [
    const Text('Penjualan Surplus', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
    const SizedBox(height: 18),
    _ProductionActionButton(icon: Icons.add, label: 'Buat Penjualan', onPressed: onCreate),
    const SizedBox(height: 22),
    if (loading) const Center(child: CircularProgressIndicator()) else if (sales.isEmpty) const Text('Belum ada penjualan surplus.'),
    if (sales.isNotEmpty) GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: sales.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: .78), itemBuilder: (_, index) => _SaleTile(sale: sales[index], products: products, onChanged: onChanged)),
  ]);
}

class _SaleTile extends StatelessWidget {
  const _SaleTile({required this.sale, required this.products, required this.onChanged});
  final SurplusSale sale;
  final List<ProductionProduct> products;
  final VoidCallback onChanged;
  @override Widget build(BuildContext context) => InkWell(borderRadius: BorderRadius.circular(22), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _SaleDetailPage(sale: sale, products: products))).then((_) => onChanged()), child: Container(padding: const EdgeInsets.fromLTRB(12, 12, 12, 10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Expanded(child: Center(child: Icon(Icons.fastfood_outlined, size: 76, color: AppColors.pdfOrange))),
    Text(sale.productName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
    const SizedBox(height: 4), Text('${sale.surplusQuantity} pcs • ${sale.status}', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12)),
    const SizedBox(height: 4), Align(alignment: Alignment.centerRight, child: Text('Rp ${sale.salePrice}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
  ])));
}
class _CreateSalePage extends StatefulWidget {
  const _CreateSalePage({required this.products, required this.api, required this.onCreated});
  final List<ProductionProduct> products;
  final SurplusSaleApi api;
  final Future<void> Function() onCreated;
  @override State<_CreateSalePage> createState() => _CreateSalePageState();
}

class _CreateSalePageState extends State<_CreateSalePage> {
  String? productId;
  final quantity = TextEditingController();
  final productionTime = TextEditingController();
  final pickupDeadline = TextEditingController();
  final salePrice = TextEditingController();
  XFile? selectedImage;
  bool saving = false;
  @override void dispose() { quantity.dispose(); productionTime.dispose(); pickupDeadline.dispose(); salePrice.dispose(); super.dispose(); }
  Future<void> _pickImage() async { final picked = await ImagePicker().pickImage(source: ImageSource.gallery); if (mounted && picked != null) setState(() => selectedImage = picked); }
  Future<void> _save() async {
    final product = widget.products.where((p) => p.id == productId).firstOrNull;
    final price = int.tryParse(salePrice.text.replaceAll('.', '').replaceAll(',', '').trim());
    if (product == null || price == null || quantity.text.trim().isEmpty || productionTime.text.trim().isEmpty || pickupDeadline.text.trim().isEmpty) { _message(context, 'Lengkapi data penjualan'); return; }
    final min = (product.initialPrice * .85).ceil(); final max = (product.initialPrice * .90).floor();
    if (price < min || price > max) { _message(context, 'Harga jual harus diskon 10-15% dari harga normal'); return; }
    setState(() => saving = true);
    try { await widget.api.create(SurplusSale(id: '', productId: product.id, productName: product.productName, surplusQuantity: int.parse(quantity.text.trim()), productionTime: productionTime.text.trim(), pickupDeadline: pickupDeadline.text.trim(), normalPrice: product.initialPrice, salePrice: price, imagePath: selectedImage?.path)); await widget.onCreated(); if (mounted) { _message(context, 'Penjualan berhasil dibuat'); Navigator.of(context).pop(); } }
    catch (_) { if (mounted) _message(context, 'Gagal membuat penjualan'); }
    finally { if (mounted) setState(() => saving = false); }
  }
  @override Widget build(BuildContext context) { final l10n = context.l10n; final selected = widget.products.where((p) => p.id == productId).firstOrNull; return _ProductionFormPage(title: 'Buat Penjualan', subtitle: 'Jual kembali produk surplus dengan harga diskon.', button: saving ? 'Menyimpan...' : 'Buat Penjualan', onSubmit: saving ? () {} : _save, children: [
    _PdfLabel(l10n.text('product_image')), const SizedBox(height: 8), Container(height: 120, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Center(child: FilledButton.icon(onPressed: _pickImage, icon: const Icon(Icons.file_upload_outlined, size: 18), label: Text(selectedImage?.name ?? l10n.text('upload_image')), style: FilledButton.styleFrom(backgroundColor: AppColors.pdfText, shape: const StadiumBorder())))),
    const SizedBox(height: 16),
    _WorkflowDropdown(label: 'Nama Produk', value: selected?.productName ?? 'Pilih produk', values: ['Pilih produk', ...widget.products.map((p) => p.productName)], onChanged: (value) { final item = widget.products.where((p) => p.productName == value).firstOrNull; setState(() => productId = item?.id); }),
    _WorkflowInput(label: 'Jumlah Produk Surplus', hint: '0', suffix: 'pcs', controller: quantity),
    _WorkflowInput(label: 'Waktu Produksi', hint: 'YYYY-MM-DD HH:MM', controller: productionTime),
    _WorkflowInput(label: 'Batas Waktu Pengambilan', hint: 'YYYY-MM-DD HH:MM', controller: pickupDeadline),
    if (selected != null) Padding(padding: const EdgeInsets.only(bottom: 8), child: Text('Harga normal: Rp ${selected.initialPrice}. Diskon wajib 10-15%.', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12))),
    _WorkflowInput(label: 'Harga Jual', hint: 'Harga setelah diskon', suffix: 'Rp', controller: salePrice),
  ]); }
}

class _SaleDetailPage extends StatefulWidget {
  const _SaleDetailPage({required this.sale, required this.products});
  final SurplusSale sale;
  final List<ProductionProduct> products;
  @override State<_SaleDetailPage> createState() => _SaleDetailPageState();
}

class _SaleDetailPageState extends State<_SaleDetailPage> {
  final api = SurplusSaleApi();
  late String productId = widget.sale.productId;
  late final quantity = TextEditingController(text: widget.sale.surplusQuantity.toString());
  late final productionTime = TextEditingController(text: widget.sale.productionTime);
  late final pickupDeadline = TextEditingController(text: widget.sale.pickupDeadline);
  late final salePrice = TextEditingController(text: widget.sale.salePrice.toString());
  XFile? selectedImage;
  bool saving = false;
  @override void dispose() { quantity.dispose(); productionTime.dispose(); pickupDeadline.dispose(); salePrice.dispose(); super.dispose(); }
  Future<void> _pickImage() async { final picked = await ImagePicker().pickImage(source: ImageSource.gallery); if (mounted && picked != null) setState(() => selectedImage = picked); }
  Future<void> _update() async {
    final product = widget.products.where((p) => p.id == productId).firstOrNull; final price = int.tryParse(salePrice.text.replaceAll('.', '').replaceAll(',', '').trim());
    if (product == null || price == null || quantity.text.trim().isEmpty || productionTime.text.trim().isEmpty || pickupDeadline.text.trim().isEmpty) { _message(context, 'Lengkapi data penjualan'); return; }
    final min = (product.initialPrice * .85).ceil(); final max = (product.initialPrice * .90).floor();
    if (price < min || price > max) { _message(context, 'Harga jual harus diskon 10-15% dari harga normal'); return; }
    setState(() => saving = true);
    try { await api.update(SurplusSale(id: widget.sale.id, productId: product.id, productName: product.productName, surplusQuantity: int.parse(quantity.text.trim()), productionTime: productionTime.text.trim(), pickupDeadline: pickupDeadline.text.trim(), normalPrice: product.initialPrice, salePrice: price, imagePath: selectedImage?.path ?? widget.sale.imagePath, status: widget.sale.status)); if (mounted) Navigator.of(context).pop(true); }
    catch (error) { if (mounted) _message(context, 'Gagal memperbarui penjualan: $error'); }
    finally { if (mounted) setState(() => saving = false); }
  }
  Future<void> _delete() async { final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(title: const Text('Hapus penjualan?'), content: const Text('Informasi penjualan surplus ini akan dihapus.'), actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus'))])) ?? false; if (!ok) return; try { await api.delete(widget.sale.id); if (mounted) Navigator.of(context).pop(true); } catch (_) { if (mounted) _message(context, 'Gagal menghapus penjualan'); } }
  @override Widget build(BuildContext context) { final selected = widget.products.where((p) => p.id == productId).firstOrNull; return _ProductionFormPage(title: 'Detail Penjualan', subtitle: 'Edit atau hapus penjualan ${widget.sale.id}.', button: saving ? 'Menyimpan...' : 'Simpan Perubahan', onSubmit: saving ? () {} : _update, children: [
    _PdfLabel('Foto Produk'), const SizedBox(height: 8), Container(height: 120, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Center(child: FilledButton.icon(onPressed: _pickImage, icon: const Icon(Icons.file_upload_outlined, size: 18), label: Text(selectedImage?.name ?? (widget.sale.imagePath == null ? 'Pilih foto' : 'Ganti foto')), style: FilledButton.styleFrom(backgroundColor: AppColors.pdfText, shape: const StadiumBorder())))),
    const SizedBox(height: 16),
    _WorkflowDropdown(label: 'Nama Produk', value: selected?.productName ?? widget.sale.productName, values: widget.products.map((p) => p.productName).toList(), onChanged: (value) { final item = widget.products.where((p) => p.productName == value).firstOrNull; if (item != null) setState(() => productId = item.id); }),
    _WorkflowInput(label: 'Jumlah Produk Surplus', hint: '0', suffix: 'pcs', controller: quantity),
    _WorkflowInput(label: 'Waktu Produksi', hint: 'YYYY-MM-DD HH:MM', controller: productionTime),
    _WorkflowInput(label: 'Batas Waktu Pengambilan', hint: 'YYYY-MM-DD HH:MM', controller: pickupDeadline),
    _WorkflowInput(label: 'Harga Jual', hint: 'Harga setelah diskon', suffix: 'Rp', controller: salePrice),
    const SizedBox(height: 8), SizedBox(width: double.infinity, child: OutlinedButton.icon(onPressed: saving ? null : _delete, icon: const Icon(Icons.delete_outline), label: const Text('Hapus Penjualan'))),
  ]); }
}
class _RescuePage extends StatefulWidget {
  const _RescuePage();

  @override
  State<_RescuePage> createState() => _RescuePageState();
}

class _RescuePageState extends State<_RescuePage> {
  @override
  Widget build(BuildContext context) => _RescueDashboard(
    onStartRescue: () =>
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const _StartRescuePage())),
  );
}

class _RescueDashboard extends StatelessWidget {
  const _RescueDashboard({required this.onStartRescue});

  final VoidCallback onStartRescue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(15, 18, 15, 100),
      children: [
        Text(
          l10n.text('rescue_subtitle'),
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Text(
              l10n.text('rescue_overview'),
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => _message(context, 'Rescue details'),
              child: Text(
                l10n.text('view_detail'),
                style: TextStyle(color: AppColors.pdfMuted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: _RescueSummaryCard(
                icon: Icons.explore_outlined,
                value: '50',
                label: l10n.text('surplus_total'),
                color: AppColors.info,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _RescueSummaryCard(
                icon: Icons.favorite_border,
                value: '45',
                label: l10n.text('donation'),
                color: AppColors.success,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _RescueSummaryCard(
                icon: Icons.delete_outline,
                value: '5',
                label: l10n.text('waste'),
                color: AppColors.pdfOrange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Text(
              l10n.text('food_rescue'),
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            TextButton(
              onPressed: onStartRescue,
              child: Text(
                l10n.text('view_all'),
                style: TextStyle(color: AppColors.pdfMuted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 274,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 2,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, index) => _RescueProductCard(
              title: index == 0 ? 'Choco Croissant' : 'Raspberry Danish',
              quantity: index == 0 ? '5 pcs' : '2 pcs',
              icon: index == 0
                  ? Icons.bakery_dining_outlined
                  : Icons.cake_outlined,
              onRescue: onStartRescue,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Text(
              l10n.text('food_rescue'),
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => _message(context, 'Semua riwayat rescue'),
              child: Text(
                l10n.text('view_all'),
                style: TextStyle(color: AppColors.pdfMuted),
              ),
            ),
          ],
        ),
        const Row(
          children: [
            Expanded(child: _RescueFilter(label: 'Semua Status')),
            SizedBox(width: 8),
            Expanded(child: _RescueFilter(label: 'Semua Jenis Transaksi')),
          ],
        ),
        const SizedBox(height: 12),
        const _RescueHistoryCard(),
      ],
    );
  }
}

class _RescueSummaryCard extends StatelessWidget {
  const _RescueSummaryCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 126,
      padding: const EdgeInsets.fromLTRB(12, 12, 8, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const Spacer(),
          Text(label, style: const TextStyle(color: AppColors.pdfMuted)),
          const SizedBox(height: 2),
          Text('$value pcs', style: const TextStyle(fontSize: 17)),
        ],
      ),
    );
  }
}

class _RescueProductCard extends StatelessWidget {
  const _RescueProductCard({
    required this.title,
    required this.quantity,
    required this.icon,
    required this.onRescue,
  });

  final String title;
  final String quantity;
  final IconData icon;
  final VoidCallback onRescue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      width: 177,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Icon(icon, size: 105, color: AppColors.pdfOrange),
            ),
          ),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                quantity,
                style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
              const Spacer(),
              Text(
                '${l10n.text('made_at')} 9:00',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            width: double.infinity,
            child: FilledButton(
              onPressed: onRescue,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.pdfText,
                shape: const StadiumBorder(),
              ),
              child: Text(l10n.text('rescue')),
            ),
          ),
        ],
      ),
    );
  }
}

class _RescueFilter extends StatelessWidget {
  const _RescueFilter({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, size: 18),
        ],
      ),
    );
  }
}

class _RescueHistoryCard extends StatelessWidget {
  const _RescueHistoryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 18),
              SizedBox(width: 8),
              Text(
                'Sep 14, 2026 10:00 am',
                style: TextStyle(color: AppColors.pdfMuted),
              ),
              Spacer(),
              _RescueStatusBadge(),
            ],
          ),
          SizedBox(height: 18),
          Text(
            'Yayasan Harapan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 4),
          Text(
            '10 pcs rescued',
            style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _RescueStatusBadge extends StatelessWidget {
  const _RescueStatusBadge();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFE6FFF3),
      borderRadius: BorderRadius.circular(18),
    ),
    child: const Text(
      'Completed',
      style: TextStyle(color: AppColors.success, fontSize: 12),
    ),
  );
}

class _StartRescuePage extends StatefulWidget {
  const _StartRescuePage();

  @override
  State<_StartRescuePage> createState() => _StartRescuePageState();
}

class _StartRescuePageState extends State<_StartRescuePage> {
  String product = 'Choco Croissant';
  String pickup = 'select_pickup_method';
  final quantity = TextEditingController(text: '5');
  final notes = TextEditingController();

  @override
  void dispose() {
    quantity.dispose();
    notes.dispose();
    super.dispose();
  }

  void _findCommunity() {
    if (pickup == context.l10n.text('select_pickup_method')) {
      _message(context, 'Pilih pickup method terlebih dahulu');
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const _SearchingCommunitiesPage()),
    );
  }

  @override
  Widget build(BuildContext context) => _ProductionFormPage(
    title: context.l10n.text('start_rescue'),
    subtitle: context.l10n.text('start_rescue_subtitle'),
    button: context.l10n.text('find_community'),
    onSubmit: _findCommunity,
    children: [
      _WorkflowDropdown(
        label: context.l10n.text('product_name'),
        value: product,
        values: const ['Choco Croissant', 'Raspberry Danish'],
        onChanged: (value) => setState(() => product = value),
      ),
      _WorkflowInput(
        label: context.l10n.text('production_quantity'),
        hint: '5',
        suffix: 'pcs',
        controller: quantity,
      ),
      _WorkflowDropdown(
        label: context.l10n.text('pickup_method'),
        value: pickup == 'select_pickup_method'
            ? context.l10n.text('select_pickup_method')
            : pickup,
        values: [
          context.l10n.text('select_pickup_method'),
          context.l10n.text('self_pickup'),
          context.l10n.text('community_pickup'),
        ],
        onChanged: (value) => setState(() => pickup = value),
      ),
      _WorkflowInput(
        label: context.l10n.text('pickup_deadline'),
        hint: '10:00 am',
        icon: Icons.schedule_outlined,
      ),
      _WorkflowInput(
        label: context.l10n.text('notes_optional'),
        hint: context.l10n.text('add_notes'),
        maxLines: 3,
        controller: notes,
      ),
    ],
  );
}

class _SearchingCommunitiesPage extends StatelessWidget {
  const _SearchingCommunitiesPage();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
              ),
            ),
            const Spacer(),
            Image.asset('assets/images/logo2.png', height: 220),
            const SizedBox(height: 34),
            Text(
              l10n.text('searching_communities'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                l10n.text('communities_description'),
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                children: [
                  _ProductionActionButton(
                    label: l10n.text('keep_waiting'),
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const _CommunityFoundPage(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.pdfText,
                        shape: const StadiumBorder(),
                      ),
                      child: Text(l10n.text('cancel')),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommunityFoundPage extends StatelessWidget {
  const _CommunityFoundPage();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
              ),
            ),
            const Spacer(),
            Text(
              l10n.text('community_found'),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                l10n.text('nearby_community_description'),
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
              ),
            ),
            const SizedBox(height: 30),
            const _CommunityCard(),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                children: [
                  _ProductionActionButton(
                    label: l10n.text('accept'),
                    onPressed: () {
                      _message(context, 'Community berhasil dipilih');
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.pdfText,
                        shape: const StadiumBorder(),
                      ),
                      child: Text(l10n.text('search_again')),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommunityCard extends StatelessWidget {
  const _CommunityCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Color(0xFF00C878),
                child: Icon(Icons.volunteer_activism, color: Colors.white),
              ),
              Spacer(),
              Icon(Icons.north_east),
            ],
          ),
          SizedBox(height: 14),
          Text(
            'Yayasan Harapan',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8),
          Text(
            l10n.text('community_description'),
            style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 18,
                color: AppColors.pdfMuted,
              ),
              SizedBox(width: 5),
              Text(
                l10n.text('location'),
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
              Spacer(),
              Icon(Icons.phone_outlined, size: 18, color: AppColors.pdfMuted),
              SizedBox(width: 5),
              Text(
                '0812 3456 7890',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.info_outline, size: 18, color: AppColors.pdfMuted),
              SizedBox(width: 5),
              Text(
                l10n.text('non_profit'),
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
              Spacer(),
              Icon(Icons.groups_outlined, size: 18, color: AppColors.pdfMuted),
              SizedBox(width: 5),
              Text(
                l10n.text('beneficiaries'),
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      children: [
        const SizedBox(height: 4),
        const Center(
          child: CircleAvatar(
            radius: 50,
            backgroundColor: Color(0xFFFFF7E8),
            child: Icon(
              Icons.bakery_dining_outlined,
              color: Color(0xFF8C4528),
              size: 52,
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Center(
          child: Text(
            'Sweet Crumbs',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(height: 4),
        Center(
          child: Text(
            context.l10n.language == AppLanguage.indonesian
                ? 'Toko roti yang menyediakan berbagai pastry, roti, dan kue segar setiap hari dengan harga terjangkau.'
                : 'A bakery that provides a variety of fresh pastries, breads and cakes every day at affordable prices.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _ProfileStat(
                icon: Icons.star_border,
                label: context.l10n.text('rating'),
                value: '4.8',
                color: Color(0xFFFFC400),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _ProfileStat(
                icon: Icons.favorite_border,
                label: context.l10n.text('likes'),
                value: '1.1k',
                color: Color(0xFFFF4E63),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _ProfileStat(
                icon: Icons.delete_outline,
                label: context.l10n.text('ranking'),
                value: '#5',
                color: AppColors.success,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(22)),
          ),
          child: Column(
            children: [
              _ProfileMenuItem(
                icon: Icons.person_outline,
                label: context.l10n.text('personal_information'),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const _PersonalInformationPage(),
                  ),
                ),
              ),
              _ProfileMenuItem(
                icon: Icons.shopping_bag_outlined,
                label: context.l10n.text('shop_information'),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const _ShopInformationPage(),
                  ),
                ),
              ),
              _ProfileMenuItem(
                icon: Icons.phone_outlined,
                label: context.l10n.text('customer_service'),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const _CustomerServicePage(),
                  ),
                ),
              ),
              _ProfileMenuItem(
                icon: Icons.chat_bubble_outline,
                label: context.l10n.text('faq'),
                onTap: () => Navigator.of(context)
                    .push(MaterialPageRoute(builder: (_) => const _FaqPage())),
              ),
              _ProfileMenuItem(
                icon: Icons.language_outlined,
                label: context.l10n.text('language'),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const LanguageSettingsScreen(),
                  ),
                ),
              ),
              _ProfileMenuItem(
                icon: Icons.logout,
                label: context.l10n.text('logout'),
                onTap: () => _confirmLogout(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

void _confirmLogout(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(context.l10n.text('logout')),
      content: Text(
        context.l10n.language == AppLanguage.indonesian
            ? 'Apakah Anda yakin ingin keluar?'
            : 'Are you sure you want to logout?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(context.l10n.text('cancel')),
        ),
        FilledButton(
          onPressed: () {
            Navigator.of(dialogContext).pop();
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const UmkmLoginScreen()),
              (route) => false,
            );
          },
          style: FilledButton.styleFrom(backgroundColor: AppColors.pdfText),
          child: Text(context.l10n.text('logout')),
        ),
      ],
    ),
  );
}

class _PersonalInformationPage extends StatefulWidget {
  const _PersonalInformationPage();

  @override
  State<_PersonalInformationPage> createState() =>
      _PersonalInformationPageState();
}

class _PersonalInformationPageState extends State<_PersonalInformationPage> {
  final nameController = TextEditingController(text: 'Sweet Crumbs Owner');
  final phoneController = TextEditingController(text: '0812 3456 7890');
  final emailController = TextEditingController(text: 'sweetcrumbs@email.com');

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _ProfileDetailPage(
    title: context.l10n.text('personal_information'),
    subtitle: context.l10n.text('personal_subtitle'),
    buttonLabel: context.l10n.text('save_changes'),
    onButtonPressed: () {
      _message(context, 'Personal information updated');
      Navigator.of(context).pop();
    },
    children: [
      _ProfileTextField(
        label: context.l10n.text('full_name'),
        controller: nameController,
        hint: context.l10n.language == AppLanguage.indonesian
            ? 'Masukkan nama lengkap Anda'
            : 'Enter your full name',
      ),
      _ProfileTextField(
        label: context.l10n.text('phone_number'),
        controller: phoneController,
        hint: context.l10n.language == AppLanguage.indonesian
            ? 'Masukkan nomor telepon Anda'
            : 'Enter your phone number',
        keyboardType: TextInputType.phone,
      ),
      _ProfileTextField(
        label: context.l10n.text('email_address'),
        controller: emailController,
        hint: context.l10n.language == AppLanguage.indonesian
            ? 'Masukkan alamat email Anda'
            : 'Enter your email address',
        keyboardType: TextInputType.emailAddress,
      ),
      const SizedBox(height: 8),
      OutlinedButton(
        onPressed: () => _message(context, 'Change password'),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.pdfText,
          minimumSize: const Size.fromHeight(48),
          shape: const StadiumBorder(),
        ),
        child: Text(context.l10n.text('change_password')),
      ),
    ],
  );
}

class _ShopInformationPage extends StatefulWidget {
  const _ShopInformationPage();

  @override
  State<_ShopInformationPage> createState() => _ShopInformationPageState();
}

class _ShopInformationPageState extends State<_ShopInformationPage> {
  final nameController = TextEditingController(text: 'Sweet Crumbs');
  final descriptionController = TextEditingController(
    text: 'A bakery that provides a variety of fresh pastries, breads and cakes every day at affordable prices.',
  );
  final addressController = TextEditingController(text: 'Bogor, Indonesia');
  String category = 'Bakery & Pastry';

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _ProfileDetailPage(
    title: context.l10n.text('shop_information'),
    subtitle: context.l10n.text('shop_subtitle'),
    buttonLabel: context.l10n.text('save_changes'),
    onButtonPressed: () {
      _message(context, 'Shop information updated');
      Navigator.of(context).pop();
    },
    children: [
      _ProfileTextField(
        label: context.l10n.text('business_name'),
        controller: nameController,
        hint: 'Enter your business name',
      ),
      _ProfileTextField(
        label: 'Description',
        controller: descriptionController,
        hint: 'Describe your shop',
        maxLines: 4,
      ),
      _ProfileTextField(
        label: context.l10n.text('business_address'),
        controller: addressController,
        hint: 'Enter your business address',
      ),
      _PdfLabel(context.l10n.text('category')),
      const SizedBox(height: 8),
      DropdownButtonFormField<String>(
        initialValue: category,
        items: const [
          DropdownMenuItem(
            value: 'Bakery & Pastry',
            child: Text('Bakery & Pastry'),
          ),
          DropdownMenuItem(value: 'Restaurant', child: Text('Restaurant')),
          DropdownMenuItem(value: 'Beverage', child: Text('Beverage')),
        ],
        onChanged: (value) => setState(() => category = value ?? category),
      ),
    ],
  );
}

class _CustomerServicePage extends StatelessWidget {
  const _CustomerServicePage();

  @override
  Widget build(BuildContext context) => _ProfileDetailPage(
    title: context.l10n.text('customer_service'),
    subtitle: context.l10n.text('customer_subtitle'),
    children: [
      _SupportCard(
        icon: Icons.support_agent,
        title: 'ResQFood Support',
        description: context.l10n.language == AppLanguage.indonesian
            ? 'Dapatkan bantuan untuk akun, produk, atau transaksi Anda.'
            : 'Get help with your account, products, or transactions.',
      ),
      const SizedBox(height: 16),
      _SupportAction(
        icon: Icons.chat_outlined,
        title: context.l10n.language == AppLanguage.indonesian
            ? 'Chat dengan Dukungan'
            : 'Chat with Support',
        subtitle: context.l10n.language == AppLanguage.indonesian
            ? 'Biasanya membalas dalam beberapa menit'
            : 'Usually replies within a few minutes',
        onTap: () => _message(
          context,
          context.l10n.language == AppLanguage.indonesian
              ? 'Chat dukungan dibuka'
              : 'Support chat opened',
        ),
      ),
      _SupportAction(
        icon: Icons.email_outlined,
        title: context.l10n.language == AppLanguage.indonesian
            ? 'Email Dukungan'
            : 'Email Support',
        subtitle: 'resqfood@gmail.com',
        onTap: () => _message(
          context,
          context.l10n.language == AppLanguage.indonesian
              ? 'Email dukungan dipilih'
              : 'Email support selected',
        ),
      ),
      _SupportAction(
        icon: Icons.phone_outlined,
        title: context.l10n.language == AppLanguage.indonesian
            ? 'Telepon Dukungan'
            : 'Call Support',
        subtitle: '0812 3456 7890',
        onTap: () => _message(
          context,
          context.l10n.language == AppLanguage.indonesian
              ? 'Menghubungi Dukungan ResQFood'
              : 'Calling ResQFood Support',
        ),
      ),
      const SizedBox(height: 16),
      Text(
        context.l10n.text('support_hours'),
        style: TextStyle(color: AppColors.pdfMuted),
      ),
    ],
  );
}

class _FaqPage extends StatelessWidget {
  const _FaqPage();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final faqs = [
      (l10n.text('how_add_product'), l10n.text('faq_add_product')),
      (l10n.text('how_start_production'), l10n.text('faq_start_production')),
      (l10n.text('how_rescue_food'), l10n.text('faq_rescue_food')),
      (l10n.text('how_change_shop'), l10n.text('faq_change_shop')),
      (l10n.text('how_forgot_password'), l10n.text('faq_forgot_password')),
    ];
    return _ProfileDetailPage(
      title: l10n.text('faq'),
      subtitle: l10n.text('faq_subtitle'),
      children: [
        ...faqs.map(
          (faq) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 16),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              title: Text(faq.$1),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    faq.$2,
                    style: const TextStyle(
                      color: AppColors.pdfMuted,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileDetailPage extends StatelessWidget {
  const _ProfileDetailPage({
    required this.title,
    required this.subtitle,
    required this.children,
    this.buttonLabel,
    this.onButtonPressed,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;
  final String? buttonLabel;
  final VoidCallback? onButtonPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                children: [
                  IconButton(
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.pdfMuted,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ...children,
                ],
              ),
            ),
            if (buttonLabel != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: _PdfButton(
                  label: buttonLabel!,
                  onPressed: onButtonPressed!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTextField extends StatelessWidget {
  const _ProfileTextField({
    required this.label,
    required this.controller,
    required this.hint,
    this.keyboardType,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;
  final int maxLines;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PdfLabel(label),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(hintText: hint),
        ),
      ],
    ),
  );
}

class _SupportCard extends StatelessWidget {
  const _SupportCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: AppColors.primary.withValues(alpha: .1),
          child: Icon(icon, color: AppColors.primary),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(color: AppColors.pdfMuted),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _SupportAction extends StatelessWidget {
  const _SupportAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(top: 10),
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: ListTile(
      onTap: onTap,
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 15),
    ),
  );
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 126,
      padding: const EdgeInsets.fromLTRB(12, 12, 8, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const Spacer(),
          Text(label, style: const TextStyle(color: AppColors.pdfMuted)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 17)),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        height: 48,
        child: Row(
          children: [
            Icon(icon, size: 22),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: const TextStyle(fontSize: 16))),
            const Icon(Icons.arrow_forward_ios_rounded, size: 15),
          ],
        ),
      ),
    );
  }
}

class _WorkflowDropdown extends StatelessWidget {
  const _WorkflowDropdown({
    required this.label,
    required this.value,
    required this.values,
    required this.onChanged,
  });
  final String label;
  final String value;
  final List<String> values;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PdfLabel(label),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: value,
          items: values
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: (item) {
            if (item != null) onChanged(item);
          },
          icon: const Icon(Icons.keyboard_arrow_down, size: 20),
        ),
      ],
    ),
  );
}

class _WorkflowInput extends StatelessWidget {
  const _WorkflowInput({
    required this.label,
    required this.hint,
    this.suffix,
    this.icon,
    this.controller,
    this.maxLines = 1,
  });
  final String label;
  final String hint;
  final String? suffix;
  final IconData? icon;
  final TextEditingController? controller;
  final int maxLines;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PdfLabel(label),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: label.contains('Quantity')
              ? TextInputType.number
              : null,
          decoration: InputDecoration(
            hintText: hint,
            suffixText: suffix,
            suffixIcon: icon == null ? null : Icon(icon, size: 18),
          ),
        ),
      ],
    ),
  );
}

class _NotificationsPage extends StatefulWidget {
  const _NotificationsPage();

  @override
  State<_NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<_NotificationsPage> {
  int filter = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filters = [
      l10n.text('all'),
      l10n.text('today'),
      l10n.text('earlier'),
    ];
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back, size: 22),
                ),
                const SizedBox(width: 14),
                Text(
                  l10n.text('notifications'),
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: filters
                  .asMap()
                  .entries
                  .map(
                    (entry) => Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => filter = entry.key),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          decoration: BoxDecoration(
                            color: filter == entry.key
                                ? AppColors.pdfText
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            entry.value,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: filter == entry.key
                                  ? Colors.white
                                  : AppColors.pdfMuted,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 22),
            Text(
              l10n.text('today_date'),
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            _NotificationTile(
              icon: Icons.auto_awesome,
              title: l10n.text('production_recommendation_ready'),
              detail: l10n.text('demand_prediction_updated'),
              time: '10:24 AM',
            ),
            _NotificationTile(
              icon: Icons.volunteer_activism_outlined,
              title: l10n.text('new_rescue_request'),
              detail: l10n.text('community_collect_surplus'),
              time: '09:10 AM',
            ),
            const SizedBox(height: 16),
            Text(
              l10n.text('earlier'),
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            _NotificationTile(
              icon: Icons.check_circle_outline,
              title: l10n.text('rescue_completed'),
              detail: l10n.text('food_rescue_collected'),
              time: 'Yesterday',
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.icon,
    required this.title,
    required this.detail,
    required this.time,
  });
  final IconData icon;
  final String title;
  final String detail;
  final String time;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: const Color(0xFFFFEEE8),
          child: Icon(icon, color: AppColors.pdfOrange, size: 19),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                detail,
                style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
            ],
          ),
        ),
        Text(
          time,
          style: const TextStyle(color: AppColors.pdfMuted, fontSize: 10),
        ),
      ],
    ),
  );
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.title, required this.action, this.onTap});
  final String title;
  final String action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      InkWell(
        onTap: onTap,
        child: Text(
          action,
          style: TextStyle(
            fontSize: 12,
            color: onTap != null ? AppColors.pdfOrange : Colors.black87,
            fontWeight: onTap != null ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    ],
  );
}

class _DashboardRecommendationBanner extends StatelessWidget {
  const _DashboardRecommendationBanner({
    required this.productName,
    required this.recommendedQty,
    required this.category,
    required this.reason,
    this.onTap,
  });

  final String productName;
  final int recommendedQty;
  final String category;
  final String reason;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFBBF7D0), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Color(0xFF16A34A),
                    size: 18,
                  ),
                ),
                const SizedBox(width: 9),
                const Expanded(
                  child: Text(
                    'Rekomendasi Produksi Cerdas',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF16A34A),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFF86EFAC)),
                  ),
                  child: const Text(
                    'Target Hari Ini',
                    style: TextStyle(fontSize: 10, color: Color(0xFF15803D), fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        reason,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.pdfMuted,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$recommendedQty',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF16A34A),
                      ),
                    ),
                    const Text(
                      'pcs disarankan',
                      style: TextStyle(fontSize: 10, color: AppColors.pdfMuted),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Buka Tab Produksi & Mulai',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.pdfOrange,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 15,
                  color: AppColors.pdfOrange,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(10, 12, 8, 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: color,
          child: Icon(icon, size: 17, color: AppColors.pdfText),
        ),
        const SizedBox(height: 13),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        Text(
          label,
          style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
        ),
      ],
    ),
  );
}

class _FoodCard extends StatelessWidget {
  const _FoodCard({
    required this.title,
    required this.quantity,
    required this.time,
    required this.color,
    required this.icon,
    required this.onTap,
  });
  final String title;
  final String quantity;
  final String time;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 102,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(child: Icon(icon, size: 66, color: Colors.white)),
        ),
        const SizedBox(height: 9),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 3),
        Row(
          children: [
            Text(
              quantity,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
            ),
            const Spacer(),
            Text(
              time,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 10),
            ),
          ],
        ),
        const SizedBox(height: 9),
        _PdfButton(label: 'Rescue', onPressed: onTap, height: 36),
      ],
    ),
  );
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({required this.icon, this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 21),
    ),
  );
}

class _PdfNavigationBar extends StatelessWidget {
  const _PdfNavigationBar({
    required this.selectedIndex,
    required this.onSelected,
  });
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.pdfText,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            index: 0,
            icon: Icons.home_outlined,
            label: l10n.text('home'),
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
          _NavItem(
            index: 1,
            icon: Icons.bar_chart_outlined,
            label: l10n.text('production'),
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
          _NavItem(
            index: 2,
            icon: Icons.sell_outlined,
            label: 'Penjualan',
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
          _NavItem(
            index: 4,
            icon: Icons.person_outline,
            label: l10n.text('profile'),
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.index,
    required this.icon,
    required this.selectedIndex,
    required this.onSelected,
    this.label,
  });
  final int index;
  final IconData icon;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final selected = index == selectedIndex;
    final child = Icon(
      icon,
      color: selected ? AppColors.pdfText : Colors.white,
    );
    return InkWell(
      onTap: () => onSelected(index),
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(
          horizontal: selected ? 18 : 10,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            child,
            if (selected && label != null) ...[
              const SizedBox(width: 7),
              Text(label!, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ],
        ),
      ),
    );
  }
}

class _PdfLabel extends StatelessWidget {
  const _PdfLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: const TextStyle(fontSize: 13));
}

class _PdfButton extends StatelessWidget {
  const _PdfButton({required this.label, required this.onPressed, this.height});
  final String label;
  final VoidCallback onPressed;
  final double? height;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height ?? 48,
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

void _message(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
