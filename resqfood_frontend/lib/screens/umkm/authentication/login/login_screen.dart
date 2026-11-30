part of '../../../umkm_home_screen.dart';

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
    if (phoneError != null || passwordError != null) return;

    setState(() => submitting = true);
    try {
      final loginResponse = await UmkmAuthApi().login(
        phone: phone,
        password: password,
      );
      final account = loginResponse['data'] is Map
          ? Map<String, dynamic>.from(loginResponse['data'] as Map)
          : <String, dynamic>{};
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(
        'resqfood.account_full_name',
        (account['full_name'] as String?)?.trim() ?? '',
      );
      final accountId = account['id'];
      if (accountId is num) {
        await preferences.setInt('resqfood.account_id', accountId.toInt());
      }
      await preferences.setString(
        'resqfood.account_store_name',
        (account['store_name'] as String?)?.trim() ?? '',
      );
      final storeImage =
          (account['store_image_path'] ?? account['store_image']) as String?;
      if (storeImage != null && storeImage.trim().isNotEmpty) {
        await preferences.setString(
          'resqfood.account_store_image',
          storeImage.trim(),
        );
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
  Widget build(BuildContext context) => buildLoginScreen(this, context);
}
