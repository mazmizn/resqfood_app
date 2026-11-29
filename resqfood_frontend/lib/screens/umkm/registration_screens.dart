part of '../umkm_home_screen.dart';

class RegistrationRoleSelectionScreen extends StatelessWidget {
  const RegistrationRoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        backgroundColor: AppColors.pdfBackground,
        title: const SizedBox.shrink(),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        children: [
          Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                l10n.text('choose_user_type'),
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                )
              ),
              Text(
                l10n.text('choose_user_type_subtitle'),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey
                )
              )
            ]
          ),
          const SizedBox(height: 20),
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
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, color: Colors.black, size: 30),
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
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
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
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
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
      color: Colors.white,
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
  bool registering = false;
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

  Future<void> _continue() async {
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
        );
        if (!mounted) return;
        _message(context, l10n.text('registration_success'));
        Navigator.of(context).pop();
      } catch (_) {
        if (mounted) _message(context, 'Pendaftaran gagal. Periksa data Anda.');
      } finally {
        if (mounted) setState(() => registering = false);
      }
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
                    onPressed: registering ? () {} : _continue,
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
    'Personal Information\n� Full name of the store owner or account administrator.\n� Email address and phone number.\n� Login credentials and account authentication information.',
    'Business Information\n� Store or business name.\n� Business address and location.\n� Business category and description.\n� Store profile picture, logo, and other business-related information.\n� Business identification or supporting documents, if requested.',
    'Operational Information\n� Daily production and sales records.\n� Product inventory and stock availability.\n� Product names, descriptions, quantities, and prices.\n� Food surplus records and product expiration information.\n� Production recommendations and operational history.',
    'Technical Information\n� Device type and operating system.\n� Application usage and activity logs.\n� Technical diagnostics and error reports.',
  ]),
  _PolicySectionData('3. How We Use Your Information', [
    'ResQFood uses collected information for the following purposes:\n� To create, verify, and manage your UMKM account.\n� To display your store profile and available products to customers.\n� To manage product listings, food surplus, and inventory.\n� To record production, sales, and operational activities.\n� To provide production recommendations based on available business data.\n� To improve food surplus management and reduce food waste.\n� To communicate important account updates and platform notifications.\n� To maintain application security and prevent fraudulent activities.\n� To improve the overall performance and functionality of ResQFood.',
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
    'These measures may include:\n� Secure account authentication.\n� Access restrictions for sensitive information.\n� Secure data transmission and storage practices.\n� Monitoring and maintenance of application systems.',
    'However, no electronic system or internet transmission can be guaranteed to be completely secure.',
  ]),
  _PolicySectionData('6. Data Retention', [
    'We retain your information for as long as necessary to provide our services, maintain operational records, fulfill legitimate business purposes, and comply with applicable legal obligations.',
    'When information is no longer required, we will take reasonable steps to delete, anonymize, or securely dispose of it in accordance with applicable regulations.',
  ]),
  _PolicySectionData('7. Your Privacy Rights', [
    'As a ResQFood user, you have the right to:\n� Access and review your personal information.\n� Request corrections to inaccurate or incomplete information.\n� Update your business profile and account details.\n� Request the deletion of personal information, subject to applicable legal requirements.\n� Withdraw consent where processing is based on consent.\n� Request information about how your personal data is processed.\n� Submit complaints regarding the handling of your personal information.',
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
    'To use ResQFood as a Store Owner, you must:\n� Provide accurate and complete registration information.\n� Use a valid email address and active phone number.\n� Provide truthful business information.\n� Maintain the confidentiality of your account credentials.\n� Keep your account information updated.\n� Use the platform only for legitimate business purposes.',
    'You are responsible for all activities conducted through your account. ResQFood reserves the right to restrict, suspend, or terminate accounts that contain false information or violate these Terms & Conditions.',
  ]),
  _PolicySectionData('3. Store Owner Responsibilities', [
    'As an UMKM Store Owner, you are responsible for:\n� Ensuring that your store information is accurate and up to date.\n� Providing clear and truthful product descriptions.\n� Maintaining accurate inventory and product availability.\n� Recording production and sales information correctly.\n� Updating product listings when stock or availability changes.\n� Responding appropriately to customer inquiries and orders.\n� Complying with applicable business, food safety, and consumer protection regulations.',
    'You must not use ResQFood to distribute misleading information, fraudulent listings, or products that violate applicable laws.',
  ]),
  _PolicySectionData('4. Product Information and Food Safety', [
    'Store Owners are fully responsible for the accuracy and safety of the food products they list on ResQFood.',
    'You must ensure that:\n� All listed products are safe and suitable for consumption.\n� Products are stored and handled under appropriate conditions.\n� Product descriptions accurately reflect the actual condition of the food.\n� Ingredients and relevant allergen information are disclosed where applicable.\n� Production dates, expiration dates, and consumption recommendations are accurate where applicable.\n� Products that are spoiled, contaminated, damaged, or otherwise unsafe are not offered for sale.\n� Any applicable food safety and labeling requirements are followed.',
    'Food surplus products must remain suitable for consumption and must never be listed solely because they are nearing expiration if their safety or quality can no longer be guaranteed. ResQFood encourages responsible food surplus management but does not authorize the sale of unsafe or unsuitable food.',
  ]),
  _PolicySectionData('5. Production and Inventory Management', [
    'ResQFood may provide features that allow Store Owners to record production, monitor inventory, manage sales, and track food surplus.',
    'You acknowledge that:\n� Operational records should reflect actual business activities.\n� Inventory quantities must be updated regularly.\n� Production and sales data should be entered accurately.\n� You are responsible for reviewing and correcting inaccurate records.\n� Historical operational data may be used to support business insights and production recommendations.',
    'You remain responsible for business decisions made using the information available in the application.',
  ]),
  _PolicySectionData('6. Production Recommendations', [
    'ResQFood may provide production recommendations based on available operational data, sales history, inventory information, and other relevant factors. These recommendations are intended to assist business planning and reduce potential food surplus.',
    'Recommendations are provided as decision-support information and are not guaranteed to produce accurate sales forecasts or business outcomes. Actual production decisions remain the responsibility of the Store Owner.',
    'Store Owners should consider market conditions, ingredient availability, customer demand, and other relevant factors before implementing recommendations. ResQFood is not responsible for business losses resulting solely from decisions made based on automated recommendations without appropriate independent consideration.',
  ]),
  _PolicySectionData('7. Product Listings and Transactions', [
    'Store Owners are responsible for ensuring that all products listed on ResQFood are available and accurately described.',
    'When participating in transactions through the platform, you agree to:\n� Honor the product information and prices displayed at the time of the transaction.\n� Provide products that match the descriptions and conditions presented.\n� Follow the applicable order confirmation and fulfillment procedures.\n� Communicate relevant product or availability changes to customers.\n� Handle customer complaints and transaction issues fairly and responsibly.',
    'Any applicable payment, pickup, delivery, cancellation, or refund procedures will follow the specific policies and features provided by ResQFood.',
  ]),
  _PolicySectionData('8. Prohibited Activities', [
    'Store Owners must not:\n� Upload false, misleading, or deceptive business information.\n� Offer expired, spoiled, contaminated, or unsafe food products.\n� Manipulate product prices or inventory information to mislead customers.\n� Use ResQFood for illegal business activities.\n� Access or attempt to access another user�s account without authorization.\n� Misuse customer information or disclose it without a valid purpose or legal basis.\n� Upload malicious files or attempt to disrupt platform operations.\n� Use the platform to distribute unauthorized or harmful content.',
    'Violations may result in warnings, listing removal, account suspension, or permanent account termination.',
  ]),
  _PolicySectionData('9. Platform Availability and Limitations', [
    'ResQFood aims to provide reliable access to its services. However, temporary interruptions may occur due to scheduled maintenance, technical issues or system failures, internet connectivity problems, third-party service disruptions, security incidents, or circumstances beyond our reasonable control.',
    'ResQFood may modify, update, or discontinue certain features to improve the platform or maintain service quality. Where reasonably possible, important changes will be communicated to users.',
  ]),
  _PolicySectionData('10. Intellectual Property', [
    'All ResQFood platform elements, including its branding, logos, interface designs, application content, and software components, are protected by applicable intellectual property laws.',
    'You may not copy, modify, distribute, or commercially exploit ResQFood�s intellectual property without prior authorization.',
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
