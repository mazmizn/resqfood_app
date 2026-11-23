import 'package:flutter/material.dart';

import '../localization/app_localizations.dart';
import '../theme/app_theme.dart';
import 'language_selection_screen.dart';
import 'umkm_home_screen.dart';

class WasteCommunityHomeScreen extends StatefulWidget {
  const WasteCommunityHomeScreen({super.key});

  @override
  State<WasteCommunityHomeScreen> createState() =>
      _WasteCommunityHomeScreenState();
}

class _WasteCommunityHomeScreenState extends State<WasteCommunityHomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = [
      _WasteDashboard(onExplore: () => setState(() => selectedIndex = 1)),
      const _WasteExplore(),
      const _WasteHistory(),
      const _WasteProfile(),
    ];
    final labels = [
      l10n.text('buyer_home'),
      l10n.text('buyer_explore'),
      l10n.text('buyer_orders'),
      l10n.text('buyer_profile'),
    ];
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: _WasteNavigationBar(
        selectedIndex: selectedIndex,
        labels: labels,
        onSelected: (index) => setState(() => selectedIndex = index),
      ),
    );
  }
}

class _WasteDashboard extends StatelessWidget {
  const _WasteDashboard({required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFFE9F7E5),
                child: Icon(Icons.recycling, color: Colors.green),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.text('waste_title'),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const Text(
                    '⌖ Bandung, Jawa Barat',
                    style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 26),
          Text(
            l10n.text('waste_label'),
            style: const TextStyle(
              color: AppColors.pdfOrange,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: .5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.text('waste_greeting'),
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.text('waste_subtitle'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 18),
          _WasteButton(
            icon: Icons.search,
            label: l10n.text('waste_search'),
            onPressed: onExplore,
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              _WasteStat(
                icon: Icons.schedule,
                label: l10n.text('waste_active_requests'),
                value: '2',
                color: AppColors.info,
              ),
              const SizedBox(width: 10),
              _WasteStat(
                icon: Icons.check_circle_outline,
                label: l10n.text('waste_managed'),
                value: l10n.text('waste_managed_value'),
                color: AppColors.success,
              ),
              const SizedBox(width: 10),
              _WasteStat(
                icon: Icons.balance,
                label: l10n.text('waste_total_managed'),
                value: '30 kg',
                color: AppColors.pdfOrange,
              ),
            ],
          ),
          const SizedBox(height: 30),
          _WasteSectionTitle(
            title: l10n.text('waste_summary'),
            action: l10n.text('community_view_history'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const WasteHistoryScreen()),
            ),
          ),
          const SizedBox(height: 10),
          _WasteRequestCard(
            name: 'Sisa Isian Buah Pastry',
            store: 'Berry Filling Studio',
            detail: '8 kg · Hari ini, 09.30',
            status: l10n.text('waste_pending'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const WastePickupCodeScreen()),
            ),
          ),
          const SizedBox(height: 10),
          _WasteRequestCard(
            name: 'Remahan Puff Pastry',
            store: 'Oven Senja Patisserie',
            detail: '15 kg · Hari ini, 08.10',
            status: l10n.text('waste_confirmed'),
            confirmed: true,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const WastePickupCodeScreen(available: true),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _WasteSectionTitle(
            title: l10n.text('waste_latest'),
            action: l10n.text('community_all'),
            onTap: onExplore,
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 245,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _WasteProductCard(
                  name: 'Remahan Puff Pastry',
                  store: 'Oven Senja Patisserie',
                  stock: '25 kg tersedia',
                  onTap: () => _openWasteDetail(context),
                ),
                _WasteProductCard(
                  name: 'Potongan Sisa Adonan',
                  store: 'Dapur Laminasi Bu Tini',
                  stock: '18 kg tersedia',
                  onTap: () => _openWasteDetail(context),
                ),
                _WasteProductCard(
                  name: 'Sisa Isian Buah Pastry',
                  store: 'Berry Filling Studio',
                  stock: '12 kg tersedia',
                  onTap: () => _openWasteDetail(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _openWasteDetail(BuildContext context) {
  Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const WasteDetailScreen()));
}

class _WasteExplore extends StatelessWidget {
  const _WasteExplore();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final products = [
      (
        'Remahan Puff Pastry',
        'Oven Senja Patisserie',
        '25 dari 40 kg tersedia',
      ),
      (
        'Potongan Sisa Adonan',
        'Dapur Laminasi Bu Tini',
        '18 dari 22 kg tersedia',
      ),
      (
        'Sisa Isian Buah Pastry',
        'Berry Filling Studio',
        '12 dari 15 kg tersedia',
      ),
      ('Pastry Tidak Lolos QC', 'Atelier Bu Retno', '9 dari 12 kg tersedia'),
      ('Pastry Kedaluwarsa', 'Maison Sinar Pagi', '7 dari 10 kg tersedia'),
      ('Sisa Topping dan Isian', 'Pastry Mini Lestari', 'Sudah ditangani'),
    ];
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 20, 17, 24),
        children: [
          Text(
            l10n.text('waste_search'),
            style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 14),
          TextField(
            decoration: InputDecoration(
              hintText: l10n.text('search_pastry_bakery'),
              prefixIcon: const Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _WasteFilter(
                label: l10n.text('waste_filter_all'),
                selected: true,
              ),
              _WasteFilter(label: l10n.text('waste_filter_dough')),
              _WasteFilter(label: l10n.text('waste_filter_reject')),
              _WasteFilter(label: l10n.text('waste_filter_rotation')),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            l10n.text('waste_found'),
            style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
          ),
          const SizedBox(height: 8),
          ...products.map(
            (product) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _WasteListProduct(
                name: product.$1,
                store: product.$2,
                stock: product.$3,
                onTap: () => _openWasteDetail(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WasteHistory extends StatelessWidget {
  const _WasteHistory();

  @override
  Widget build(BuildContext context) {
    return const WasteHistoryScreen(showBackButton: false);
  }
}

class WasteHistoryScreen extends StatelessWidget {
  const WasteHistoryScreen({this.showBackButton = true, super.key});

  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: showBackButton
          ? AppBar(
              title: Text(l10n.text('waste_history')),
              backgroundColor: AppColors.pdfBackground,
            )
          : null,
      body: ListView(
        padding: EdgeInsets.fromLTRB(16, showBackButton ? 8 : 20, 16, 24),
        children: [
          if (!showBackButton)
            Text(
              l10n.text('waste_history'),
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
            ),
          const SizedBox(height: 12),
          _WasteHistoryCard(
            name: 'Sisa Isian Buah Pastry',
            store: 'Berry Filling Studio',
            detail: '8 kg · Hari ini, 09.30',
            status: l10n.text('waste_pending'),
            action: l10n.text('waste_view_status'),
            onAction: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const WastePickupCodeScreen()),
            ),
          ),
          _WasteHistoryCard(
            name: 'Remahan Puff Pastry',
            store: 'Oven Senja Patisserie',
            detail: '15 kg · Hari ini, 08.10',
            status: l10n.text('waste_confirmed'),
            action: l10n.text('waste_view_pickup'),
            confirmed: true,
            onAction: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const WastePickupCodeScreen(available: true),
              ),
            ),
          ),
          _WasteHistoryCard(
            name: 'Potongan Sisa Adonan',
            store: 'Dapur Laminasi Bu Tini',
            detail: '20 kg · 14 Mei 2025',
            status: l10n.text('waste_finished'),
            action: l10n.text('give_rating'),
            confirmed: true,
          ),
          _WasteHistoryCard(
            name: 'Pastry Tidak Lolos QC',
            store: 'Atelier Bu Retno',
            detail: '10 kg · 10 Mei 2025',
            status: l10n.text('waste_finished'),
            action: l10n.text('review_sent'),
            confirmed: true,
          ),
        ],
      ),
    );
  }
}

class _WasteProfile extends StatelessWidget {
  const _WasteProfile();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(25, 18, 25, 20),
        children: [
          Text(
            l10n.text('buyer_profile'),
            style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(22)),
            ),
            child: Column(
              children: [
                _WasteProfileMenuItem(
                  icon: Icons.person_outline,
                  label: l10n.text('personal_information'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const WastePersonalInformationScreen(),
                    ),
                  ),
                ),
                _WasteProfileMenuItem(
                  icon: Icons.receipt_long_outlined,
                  label: l10n.text('order_history'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const WasteHistoryScreen(),
                    ),
                  ),
                ),
                _WasteProfileMenuItem(
                  icon: Icons.phone_outlined,
                  label: l10n.text('customer_service'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const WasteSupportScreen(),
                    ),
                  ),
                ),
                _WasteProfileMenuItem(
                  icon: Icons.chat_bubble_outline,
                  label: l10n.text('faq'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const WasteFaqScreen()),
                  ),
                ),
                _WasteProfileMenuItem(
                  icon: Icons.language_outlined,
                  label: l10n.text('language'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const LanguageSettingsScreen(),
                    ),
                  ),
                ),
                _WasteProfileMenuItem(
                  icon: Icons.logout,
                  label: l10n.text('logout'),
                  onTap: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const UmkmLoginScreen()),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WasteProfileMenuItem extends StatelessWidget {
  const _WasteProfileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppColors.pdfOrange),
      title: Text(label, style: const TextStyle(fontSize: 13)),
      trailing: const Icon(Icons.chevron_right, size: 19),
      onTap: onTap,
    );
  }
}

class WastePersonalInformationScreen extends StatelessWidget {
  const WastePersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _WasteProfilePage(
      title: l10n.text('personal_information'),
      child: Column(
        children: [
          _WasteProfileRow(
            icon: Icons.recycling,
            label: l10n.text('waste_responsible'),
            value: 'Pak Dimas',
          ),
          _WasteProfileRow(
            icon: Icons.phone_outlined,
            label: l10n.text('phone'),
            value: '0813-9988-2210',
          ),
          _WasteProfileRow(
            icon: Icons.location_on_outlined,
            label: l10n.text('address'),
            value: 'Jl. Setiabudi No. 77, Sukasari, Bandung',
          ),
          _WasteProfileRow(
            icon: Icons.search,
            label: l10n.text('waste_area'),
            value: 'Bandung Utara dan Tengah',
          ),
        ],
      ),
    );
  }
}

class WasteSupportScreen extends StatelessWidget {
  const WasteSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _WasteProfilePage(
      title: l10n.text('customer_service'),
      child: Column(
        children: [
          const Icon(
            Icons.support_agent_outlined,
            color: AppColors.pdfOrange,
            size: 48,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.text('customer_subtitle'),
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 16),
          SelectableText(
            l10n.text('support_email'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class WasteFaqScreen extends StatelessWidget {
  const WasteFaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _WasteProfilePage(
      title: l10n.text('faq'),
      child: Column(
        children: [
          Text(
            l10n.text('faq_subtitle'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(l10n.text('how_rescue_food')),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(l10n.text('faq_rescue_food')),
              ),
            ],
          ),
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(l10n.text('how_forgot_password')),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(l10n.text('faq_forgot_password')),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WasteProfilePage extends StatelessWidget {
  const _WasteProfilePage({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppColors.pdfBackground,
      ),
      body: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          Card(
            child: Padding(padding: const EdgeInsets.all(16), child: child),
          ),
        ],
      ),
    );
  }
}

class WasteDetailScreen extends StatelessWidget {
  const WasteDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _WastePage(
      title: l10n.text('waste_detail'),
      bottom: _WasteButton(
        label: l10n.text('waste_request'),
        onPressed: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const WasteQuantityScreen())),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 8, 17, 100),
        children: [
          const _WasteHero(),
          const SizedBox(height: 14),
          const Text(
            'Remahan Puff Pastry',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          const Text(
            'Oven Senja Patisserie  ·  ⌖ Dago, Bandung · 2,1 km',
            style: TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 18),
          _WasteInfoCard(
            children: [
              _WasteDetailLine(
                label: l10n.text('waste_available'),
                value: '25 kg',
              ),
              _WasteDetailLine(label: l10n.text('unit_price'), value: 'Waste'),
              Text(
                l10n.text('waste_stock_detail'),
                style: const TextStyle(color: AppColors.success, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            l10n.text('description'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.text('waste_description'),
            style: const TextStyle(color: AppColors.pdfMuted, height: 1.4),
          ),
          const SizedBox(height: 22),
          Text(
            l10n.text('waste_information'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          _WasteInfoCard(
            children: [
              _WasteDetailLine(
                label: l10n.text('community_pickup_location'),
                value: 'Oven Senja Patisserie, Jl. Dago No. 21',
              ),
              _WasteDetailLine(
                label: l10n.text('community_pickup_time'),
                value: 'Hari ini, 16.00 - 18.00',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class WasteQuantityScreen extends StatefulWidget {
  const WasteQuantityScreen({super.key});

  @override
  State<WasteQuantityScreen> createState() => _WasteQuantityScreenState();
}

class _WasteQuantityScreenState extends State<WasteQuantityScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _WastePage(
      title: l10n.text('waste_quantity'),
      bottom: _WasteButton(
        label: l10n.text('waste_confirm_request'),
        onPressed: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const WasteConfirmScreen())),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 8, 17, 90),
        children: [
          const _WasteSummary(),
          const SizedBox(height: 26),
          Text(
            l10n.text('waste_requested'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.text('waste_available_note'),
            style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              IconButton(
                onPressed: quantity == 1
                    ? null
                    : () => setState(() => quantity--),
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.pdfMuted),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    '$quantity kg',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 17),
                  ),
                ),
              ),
              IconButton(
                onPressed: () => setState(() => quantity++),
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _WasteNotice(text: l10n.text('waste_quantity_note')),
        ],
      ),
    );
  }
}

class WasteConfirmScreen extends StatelessWidget {
  const WasteConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _WastePage(
      title: l10n.text('waste_confirm_request'),
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _WasteButton(
            label: l10n.text('waste_confirm_send'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const WasteSuccessScreen()),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.text('waste_change_quantity')),
          ),
        ],
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 8, 17, 110),
        children: [
          Text(
            l10n.text('waste_review'),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 14),
          _WasteInfoCard(
            children: [
              const _WasteSummary(),
              const Divider(),
              _WasteDetailLine(
                label: l10n.text('waste_requested'),
                value: '1 kg',
              ),
              _WasteDetailLine(
                label: l10n.text('community_pickup_location'),
                value: 'Oven Senja Patisserie, Jl. Dago No. 21',
              ),
              _WasteDetailLine(
                label: l10n.text('community_pickup_time'),
                value: 'Hari ini, 16.00 - 18.00',
              ),
            ],
          ),
          const SizedBox(height: 14),
          _WasteNotice(text: l10n.text('waste_code_detail')),
        ],
      ),
    );
  }
}

class WasteSuccessScreen extends StatelessWidget {
  const WasteSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.success,
                  child: Icon(Icons.check, color: AppColors.pdfText, size: 55),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.text('waste_success'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.text('waste_success_detail'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.pdfMuted,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 26),
                _WasteButton(
                  label: l10n.text('waste_view_pickup'),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          const WastePickupCodeScreen(available: true),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.of(context).popUntil((route) => route.isFirst),
                  child: Text(l10n.text('community_back_dashboard')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class WastePickupCodeScreen extends StatelessWidget {
  const WastePickupCodeScreen({this.available = false, super.key});

  final bool available;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _WastePage(
      title: l10n.text('waste_pickup_code'),
      bottom: _WasteButton(
        label: l10n.text('community_back_dashboard'),
        onPressed: () =>
            Navigator.of(context).popUntil((route) => route.isFirst),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 8, 17, 90),
        children: [
          _WasteInfoCard(
            children: [
              const _WasteSummary(),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: available
                    ? Column(
                        children: [
                          Text(
                            l10n.text('waste_pickup_code').toUpperCase(),
                            style: const TextStyle(
                              color: AppColors.pdfMuted,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'WS-8M2D',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 4,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.copy, size: 16),
                            label: Text(l10n.text('copy_code')),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          const Icon(
                            Icons.lock_outline,
                            color: Colors.amber,
                            size: 36,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            l10n.text('waste_code_unavailable'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.text('waste_code_detail'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppColors.pdfMuted),
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 12),
              _WasteDetailLine(
                label: l10n.text('waste_responsible'),
                value: 'Oven Senja Patisserie',
              ),
              _WasteDetailLine(
                label: l10n.text('community_pickup_location'),
                value: 'Oven Senja Patisserie, Jl. Dago No. 21',
              ),
              _WasteDetailLine(
                label: l10n.text('community_pickup_time'),
                value: l10n.text('waste_pickup_schedule'),
              ),
            ],
          ),
          if (available) ...[
            const SizedBox(height: 14),
            Text(
              l10n.text('waste_pickup_note'),
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }
}

class _WastePage extends StatelessWidget {
  const _WastePage({
    required this.title,
    required this.child,
    required this.bottom,
  });

  final String title;
  final Widget child;
  final Widget bottom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppColors.pdfBackground,
      ),
      body: child,
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: bottom,
      ),
    );
  }
}

class _WasteNavigationBar extends StatelessWidget {
  const _WasteNavigationBar({
    required this.selectedIndex,
    required this.labels,
    required this.onSelected,
  });

  final int selectedIndex;
  final List<String> labels;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.home_outlined,
      Icons.search_rounded,
      Icons.history_rounded,
      Icons.person_outline_rounded,
    ];
    return SafeArea(
      minimum: const EdgeInsets.only(bottom: 12),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: AppColors.pdfText,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            icons.length,
            (index) => InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => onSelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(
                  horizontal: selectedIndex == index ? 13 : 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: selectedIndex == index
                      ? Colors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icons[index],
                      size: 17,
                      color: selectedIndex == index
                          ? AppColors.pdfText
                          : Colors.white,
                    ),
                    if (selectedIndex == index) ...[
                      const SizedBox(width: 6),
                      Text(
                        labels[index],
                        style: const TextStyle(
                          color: AppColors.pdfText,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WasteButton extends StatelessWidget {
  const _WasteButton({required this.label, required this.onPressed, this.icon});

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 20),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.pdfText,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
      ),
    );
  }
}

class _WasteStat extends StatelessWidget {
  const _WasteStat({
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
    return Expanded(
      child: Container(
        height: 145,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x10000000),
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor: color.withAlpha(25),
              child: Icon(icon, color: color, size: 18),
            ),
            const Spacer(),
            Text(
              label,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _WasteSectionTitle extends StatelessWidget {
  const _WasteSectionTitle({
    required this.title,
    required this.action,
    required this.onTap,
  });

  final String title;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
          ),
        ),
        TextButton(onPressed: onTap, child: Text(action)),
      ],
    );
  }
}

class _WasteRequestCard extends StatelessWidget {
  const _WasteRequestCard({
    required this.name,
    required this.store,
    required this.detail,
    required this.status,
    required this.onTap,
    this.confirmed = false,
  });

  final String name;
  final String store;
  final String detail;
  final String status;
  final VoidCallback onTap;
  final bool confirmed;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        leading: const _WasteThumbnail(),
        title: Text(name, style: const TextStyle(fontSize: 14)),
        subtitle: Text(
          '$detail · $store',
          style: const TextStyle(fontSize: 11),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _WasteStatus(label: status, confirmed: confirmed),
            const Icon(Icons.chevron_right, size: 18),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}

class _WasteProductCard extends StatelessWidget {
  const _WasteProductCard({
    required this.name,
    required this.store,
    required this.stock,
    required this.onTap,
  });

  final String name;
  final String store;
  final String stock;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x10000000),
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _WasteThumbnail(height: 125),
            const SizedBox(height: 8),
            Text(name, maxLines: 2, overflow: TextOverflow.ellipsis),
            Text(
              store,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
            ),
            const SizedBox(height: 6),
            Text(
              stock,
              style: const TextStyle(color: AppColors.success, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _WasteListProduct extends StatelessWidget {
  const _WasteListProduct({
    required this.name,
    required this.store,
    required this.stock,
    required this.onTap,
  });

  final String name;
  final String store;
  final String stock;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(9),
          child: Row(
            children: [
              const _WasteThumbnail(height: 105, width: 105),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _WasteStatus(label: 'Waste'),
                    const SizedBox(height: 4),
                    Text(name, style: const TextStyle(fontSize: 15)),
                    Text(
                      store,
                      style: const TextStyle(
                        color: AppColors.pdfMuted,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.pdfBorder,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: .7,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      stock,
                      style: const TextStyle(
                        color: AppColors.pdfMuted,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      '⌖ Bandung · 2,1 km',
                      style: TextStyle(color: AppColors.pdfMuted, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WasteHistoryCard extends StatelessWidget {
  const _WasteHistoryCard({
    required this.name,
    required this.store,
    required this.detail,
    required this.status,
    required this.action,
    this.confirmed = false,
    this.onAction,
  });

  final String name;
  final String store;
  final String detail;
  final String status;
  final String action;
  final bool confirmed;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const _WasteThumbnail(height: 57, width: 57),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontSize: 15)),
                      Text(
                        store,
                        style: const TextStyle(
                          color: AppColors.pdfMuted,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        detail,
                        style: const TextStyle(
                          color: AppColors.pdfMuted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _WasteStatus(label: status, confirmed: confirmed),
            const Divider(height: 20),
            if (onAction != null)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(onPressed: onAction, child: Text(action)),
              )
            else
              Text(
                action,
                style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
          ],
        ),
      ),
    );
  }
}

class _WasteStatus extends StatelessWidget {
  const _WasteStatus({required this.label, this.confirmed = false});

  final String label;
  final bool confirmed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: confirmed ? const Color(0xFFE7F0FF) : const Color(0xFFFFF6D6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: confirmed ? AppColors.info : const Color(0xFF956A00),
          fontSize: 10,
        ),
      ),
    );
  }
}

class _WasteThumbnail extends StatelessWidget {
  const _WasteThumbnail({this.width = 62, this.height = 62});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFD8B09A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.recycling, color: Color(0xFF6E3D24), size: 30),
    );
  }
}

class _WasteFilter extends StatelessWidget {
  const _WasteFilter({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      decoration: BoxDecoration(
        color: selected ? AppColors.pdfText : Colors.white,
        border: Border.all(
          color: selected ? AppColors.pdfText : AppColors.pdfMuted,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : AppColors.pdfText,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _WasteInfoCard extends StatelessWidget {
  const _WasteInfoCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: children),
      ),
    );
  }
}

class _WasteDetailLine extends StatelessWidget {
  const _WasteDetailLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(value, textAlign: TextAlign.right)),
        ],
      ),
    );
  }
}

class _WasteHero extends StatelessWidget {
  const _WasteHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 270,
      decoration: BoxDecoration(
        color: const Color(0xFFD8B09A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Icon(Icons.recycling, color: Color(0xFF6E3D24), size: 100),
    );
  }
}

class _WasteSummary extends StatelessWidget {
  const _WasteSummary();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _WasteThumbnail(height: 70, width: 70),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Remahan Puff Pastry', style: TextStyle(fontSize: 15)),
              const Text(
                'Oven Senja Patisserie',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
              const Text(
                '25 dari 40 kg tersedia',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WasteNotice extends StatelessWidget {
  const _WasteNotice({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE5EEFF),
        border: Border.all(color: AppColors.info),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: AppColors.info, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(height: 1.4))),
        ],
      ),
    );
  }
}

class _WasteProfileRow extends StatelessWidget {
  const _WasteProfileRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFFFEEE7),
        child: Icon(icon, color: AppColors.pdfOrange, size: 18),
      ),
      title: Text(
        label,
        style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
      ),
      subtitle: Text(value),
    );
  }
}
