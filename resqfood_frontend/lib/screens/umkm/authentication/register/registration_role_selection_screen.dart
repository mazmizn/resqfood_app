part of '../../../umkm_home_screen.dart';

class RegistrationRoleSelectionScreen extends StatelessWidget {
  const RegistrationRoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(backgroundColor: AppColors.pdfBackground, title: const SizedBox.shrink()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(l10n.text('choose_user_type'), style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(l10n.text('choose_user_type_subtitle'), style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: const Icon(Icons.storefront_outlined, color: Colors.black, size: 30),
              title: Text(l10n.text('umkm_owner'), style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Padding(padding: const EdgeInsets.only(top: 6), child: Text(l10n.text('umkm_owner_subtitle'))),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegisterScreen())),
            ),
          ),
        ],
      ),
    );
  }
}
