part of '../umkm_home_screen.dart';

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
    this.hint,
    this.enabled = true,
  });
  final String label;
  final String? value;
  final List<String> values;
  final ValueChanged<String> onChanged;
  final String? hint;
  final bool enabled;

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
          hint: hint == null ? null : Text(hint!),
          items: values
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: enabled ? (item) {
            if (item != null) onChanged(item);
          } : null,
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
    this.prefix,
    this.icon,
    this.controller,
    this.maxLines = 1,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.onChanged,
  });
  final String label;
  final String hint;
  final String? suffix;
  final String? prefix;
  final IconData? icon;
  final TextEditingController? controller;
  final int maxLines;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;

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
          enabled: enabled,
          readOnly: readOnly,
          onTap: onTap,
          onChanged: onChanged,
          maxLines: maxLines,
          keyboardType: label.contains('Quantity')
              ? TextInputType.number
              : null,
          decoration: InputDecoration(
            hintText: hint,
            prefixText: prefix == null ? null : '$prefix ',
            suffixText: suffix,
            suffixIcon: icon == null ? null : Icon(icon, size: 18),
          ),
        ),
      ],
    ),
  );
}
