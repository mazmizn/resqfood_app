part of '../umkm_home_screen.dart';

enum _DemoAccountStatus {
  active,
  approved,
  pending,
  rejected,
  suspended,
  invalid,
}

class _DemoAccount {
  const _DemoAccount(this.phone, this.roleKey, this.status);

  final String phone;
  final String roleKey;
  final _DemoAccountStatus status;
}

const _demoAccounts = [
  _DemoAccount('081277005412', 'buyer', _DemoAccountStatus.active),
  _DemoAccount('081234567890', 'umkm', _DemoAccountStatus.approved),
  _DemoAccount(
    '081234567801',
    'food_community',
    _DemoAccountStatus.active,
  ),
  _DemoAccount(
    '081234567802',
    'waste_community',
    _DemoAccountStatus.active,
  ),
  _DemoAccount('081234567803', 'pending', _DemoAccountStatus.pending),
  _DemoAccount('081234567804', 'rejected', _DemoAccountStatus.rejected),
  _DemoAccount(
    '081234567805',
    'suspended',
    _DemoAccountStatus.suspended,
  ),
  _DemoAccount('081234567806', 'invalid', _DemoAccountStatus.invalid),
];

class UmkmLoginScreen extends StatefulWidget {
  const UmkmLoginScreen({super.key});

  @override
  State<UmkmLoginScreen> createState() => _UmkmLoginScreenState();
}

class _UmkmLoginScreenState extends State<UmkmLoginScreen> {
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;
  bool submitting = false;
  bool _loginPasswordVisible = false;
  String? loginError;
  String? phoneError;
  String? passwordError;

  @override
  void initState() {
    super.initState();
    _restoreRememberedPhone();
  }

  Future<void> _restoreRememberedPhone() async {
    final preferences = await SharedPreferences.getInstance();
    if (!mounted) return;
    final savedPhone = preferences.getString('resqfood.remembered_phone');
    if (savedPhone != null && savedPhone.isNotEmpty) {
      phoneController.text = savedPhone;
      setState(() => rememberMe = true);
    }
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    final phone = phoneController.text.replaceAll(RegExp(r'[^0-9]'), '');
    final password = passwordController.text;
    setState(() {
      phoneError = phone.length < 10 || phone.length > 15
          ? 'Nomor telepon tidak valid.'
          : null;
      passwordError = password.length < 8 ? 'Minimal password 8 karakter' : null;
      loginError = null;
    });
    if (phoneError != null || passwordError != null) {
      return;
    }

    setState(() => submitting = true);
    try {
      final loginResponse = await UmkmAuthApi().login(phone: phone, password: password);
      final account = loginResponse['data'] is Map
          ? Map<String, dynamic>.from(loginResponse['data'] as Map)
          : <String, dynamic>{};
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(
        'resqfood.account_full_name',
        (account['full_name'] as String?)?.trim() ?? '',
      );
      await preferences.setString(
        'resqfood.account_store_name',
        (account['store_name'] as String?)?.trim() ?? '',
      );
      final storeImage = (account['store_image_path'] ?? account['store_image']) as String?;
      if (storeImage != null && storeImage.trim().isNotEmpty) {
        await preferences.setString('resqfood.account_store_image', storeImage.trim());
      } else {
        await preferences.remove('resqfood.account_store_image');
      }
      if (rememberMe) {
        await preferences.setString('resqfood.remembered_phone', phone);
      } else {
        await preferences.remove('resqfood.remembered_phone');
      }
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const UmkmHomeScreen()),
      );
    } catch (_) {
      if (mounted) {
        setState(() {
          submitting = false;
          loginError = context.l10n.text('invalid_credentials');
        });
      }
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
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                child: Column(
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
            SizedBox(height: keyboardOpen ? 12 : 50),
            _AuthHeader(
              title: l10n.text('welcome_back'),
              subtitle: l10n.text('login_subtitle'),
              imageHeight: keyboardOpen ? 92 : 180,
            ),
            SizedBox(height: keyboardOpen ? 12 : 28),
            TextField(
              controller: phoneController,
              enabled: !submitting,
              keyboardType: TextInputType.phone,
              style: TextStyle(color: phoneError == null ? Colors.black : Colors.red),
              decoration: _authInputDecoration(l10n.text('phone_hint'), errorText: phoneError),
              onChanged: (_) {
                setState(() { phoneError = null; loginError = null; });
              },
            ),
            SizedBox(height: keyboardOpen ? 10 : 18),
            TextField(
              controller: passwordController,
              enabled: !submitting,
              style: TextStyle(color: passwordError == null && loginError == null ? Colors.black : Colors.red),
              obscureText: !_loginPasswordVisible,
              decoration: _authInputDecoration(l10n.text('enter_password'), errorText: passwordError ?? loginError, suffixIcon: IconButton(onPressed: () => setState(() => _loginPasswordVisible = !_loginPasswordVisible), icon: Icon(_loginPasswordVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined))),
              onChanged: (_) {
                setState(() { passwordError = null; loginError = null; });
              },
            ),
            SizedBox(height: keyboardOpen ? 8 : 16),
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
                  ],
                ),
                  ),
                ),
            ),
            Transform.translate(
              offset: Offset.zero,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: Column(
                  children: [
              _PdfButton(label: submitting ? 'Memproses...' : l10n.text('login'), onPressed: submitting ? () {} : _signIn),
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
                        fontWeight: FontWeight.normal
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
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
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
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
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
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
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
