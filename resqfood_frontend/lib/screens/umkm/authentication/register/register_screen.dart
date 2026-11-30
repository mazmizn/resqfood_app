part of '../../../umkm_home_screen.dart';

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
  bool registering = false;
  String foodCategory = '';
  String operationalHours = '';
  XFile? storeImage;

  Future<void> _pickStoreImage() async {
    if (registering) return;
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (mounted && picked != null) setState(() => storeImage = picked);
  }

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

  Future<void> _continue() async {
    final l10n = context.l10n;
    if (step == 0 && (fullNameController.text.trim().isEmpty || phoneController.text.trim().isEmpty || passwordController.text.isEmpty || confirmPasswordController.text.isEmpty)) {
      _message(context, l10n.text('complete_required_data'));
      return;
    }
    if (step == 0 && passwordController.text != confirmPasswordController.text) {
      _message(context, l10n.text('password_not_match'));
      return;
    }
    if (step == 1 && (storeNameController.text.trim().isEmpty || descriptionController.text.trim().isEmpty || addressController.text.trim().isEmpty || foodCategory.isEmpty || operationalHours.isEmpty)) {
      _message(context, l10n.text('complete_required_data'));
      return;
    }
    if (step < 2) {
      setState(() => step++);
      return;
    }
    if (!agreedToPolicies) {
      _message(context, l10n.text('accept_policies'));
      return;
    }
    setState(() => registering = true);
    try {
      await UmkmAuthApi().register(
        fullName: fullNameController.text.trim(),
        phone: phoneController.text.replaceAll(RegExp(r'[^0-9]'), ''),
        password: passwordController.text,
        storeName: storeNameController.text.trim(),
        description: descriptionController.text.trim(),
        address: addressController.text.trim(),
        foodCategory: foodCategory,
        operationalHours: operationalHoursController.text.trim(),
        storeImagePath: storeImage?.path,
      );
      if (!mounted) return;
      _message(context, l10n.text('registration_success'));
      Navigator.of(context).pop();
    } catch (_) {
      if (mounted) _message(context, 'Pendaftaran gagal. Periksa data Anda.');
    } finally {
      if (mounted) setState(() => registering = false);
    }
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
                  IconButton(alignment: Alignment.centerLeft, padding: EdgeInsets.zero, onPressed: step == 0 ? _showLogin : () => setState(() => step--), icon: const Icon(Icons.arrow_back)),
                  const SizedBox(height: 18),
                  Text(l10n.text('register_step').replaceFirst('{step}', '${step + 1}'), style: const TextStyle(color: AppColors.pdfMuted)),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: (step + 1) / 3, minHeight: 4, backgroundColor: AppColors.pdfBorder, color: AppColors.pdfOrange, borderRadius: BorderRadius.circular(4)),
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
                  _PdfButton(label: registering ? 'Memproses...' : step == 2 ? l10n.text('agree_and_sign_up') : l10n.text('continue'), onPressed: registering ? () {} : _continue),
                  const SizedBox(height: 10),
                  TextButton(onPressed: _showLogin, child: Text.rich(TextSpan(text: l10n.text('already_have_account'), style: TextStyle(color: AppColors.pdfText), children: [TextSpan(text: l10n.text('login'), style: const TextStyle(fontWeight: FontWeight.w700))]))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
