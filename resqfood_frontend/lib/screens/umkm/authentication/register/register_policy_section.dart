part of '../../../umkm_home_screen.dart';

extension _RegisterPolicySection on _RegisterScreenState {
  Widget _buildPolicies() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.text('policies_consent'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Text(l10n.text('policies_subtitle'), style: const TextStyle(color: AppColors.pdfMuted)),
        const SizedBox(height: 24),
        const Text('Last Updated: 10/08/2026', style: TextStyle(color: AppColors.pdfMuted)),
        const SizedBox(height: 22),
        _policyText('Privacy Policy', 'ResQFood does not sell your personal data. Some information, such as store and product details, may be shown to other users when needed for app features. Private information will not be publicly displayed unless necessary.'),
        const SizedBox(height: 22),
        _policyText('Terms & Conditions', 'Store owners are responsible for providing food that matches the listed information. Users should check the food before consuming it. Do not consume food if it appears unsafe, damaged, spoiled, or unusual.'),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: agreedToPolicies,
              onChanged: (value) => setState(() => agreedToPolicies = value ?? false),
              fillColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.selected) ? AppColors.pdfText : Colors.white),
              side: const BorderSide(color: AppColors.pdfBorder),
            ),
            const Expanded(child: Padding(padding: EdgeInsets.only(top: 11), child: Text("I have read and agree to ResQFood's Privacy Policy and Terms & Conditions."))),
          ],
        ),
      ],
    );
  }

  Widget _policyText(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Text(description, style: const TextStyle(color: AppColors.pdfMuted, height: 1.4)),
      ],
    );
  }
}
