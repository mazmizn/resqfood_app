import 'package:flutter/material.dart';

import '../localization/app_localizations.dart';
import '../theme/app_theme.dart';
import 'language_selection_screen.dart';
import 'umkm_home_screen.dart';

class FoodCommunityHomeScreen extends StatefulWidget {
  const FoodCommunityHomeScreen({super.key});

  @override
  State<FoodCommunityHomeScreen> createState() =>
      _FoodCommunityHomeScreenState();
}

class _FoodCommunityHomeScreenState extends State<FoodCommunityHomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = [
      _CommunityDashboard(onExplore: () => setState(() => selectedIndex = 1)),
      const _CommunityExplore(),
      const _CommunityRequests(),
      const _CommunityProfile(),
    ];
    final labels = [
      l10n.text('buyer_home'),
      l10n.text('buyer_explore'),
      l10n.text('buyer_orders'),
      l10n.text('buyer_profile'),
    ];
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: _CommunityNavigationBar(
        selectedIndex: selectedIndex,
        labels: labels,
        onSelected: (index) => setState(() => selectedIndex = index),
      ),
    );
  }
}

class _CommunityDashboard extends StatelessWidget {
  const _CommunityDashboard({required this.onExplore});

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
                child: Icon(Icons.favorite_border, color: Colors.green),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.text('community_food_title'),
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
            l10n.text('community_food_label'),
            style: const TextStyle(
              color: AppColors.pdfOrange,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: .5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.text('community_greeting'),
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.text('community_food_subtitle'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 18),
          _CommunityPrimaryButton(
            icon: Icons.search,
            label: l10n.text('community_search'),
            onPressed: onExplore,
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              _CommunityStat(
                icon: Icons.schedule,
                label: l10n.text('community_active_requests'),
                value: '2',
                color: AppColors.info,
              ),
              const SizedBox(width: 10),
              _CommunityStat(
                icon: Icons.check_circle_outline,
                label: l10n.text('community_accepted'),
                value: l10n.text('community_accepted_value'),
                color: AppColors.success,
              ),
              const SizedBox(width: 10),
              _CommunityStat(
                icon: Icons.favorite_border,
                label: l10n.text('community_total_received'),
                value: l10n.text('community_received_value'),
                color: AppColors.pdfOrange,
              ),
            ],
          ),
          const SizedBox(height: 30),
          _CommunitySectionTitle(
            title: l10n.text('community_request_summary'),
            action: l10n.text('community_view_history'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const CommunityRequestHistoryScreen(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _CommunityRequestCard(
            name: 'Fruit Tart Mini',
            store: 'Tart Nusantara',
            quantity: '6 toples · Hari ini, 09.15',
            status: l10n.text('community_pending'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const CommunityPickupCodeScreen(),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _CommunityRequestCard(
            name: 'Danish Apel Kayu Manis',
            store: 'Atelier Bu Retno',
            quantity: '10 porsi · Hari ini, 08.40',
            status: l10n.text('community_confirmed'),
            confirmed: true,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    const CommunityPickupCodeScreen(available: true),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _CommunitySectionTitle(
            title: l10n.text('community_new_pastry'),
            action: l10n.text('community_all'),
            onTap: onExplore,
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 245,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _CommunityProductCard(
                  name: 'Croissant Butter Classic',
                  store: 'Maison Sinar Pagi',
                  stock: '24 pcs tersedia',
                  onTap: () => _openDetail(context),
                ),
                _CommunityProductCard(
                  name: 'Danish Apel Kayu Manis',
                  store: 'Atelier Bu Retno',
                  stock: '18 porsi tersedia',
                  onTap: () => _openDetail(context),
                ),
                _CommunityProductCard(
                  name: 'Assorted Mini Pastry',
                  store: 'Dapur Pastry Lestari',
                  stock: '30 pcs tersedia',
                  onTap: () => _openDetail(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _openDetail(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => const CommunityProductDetailScreen()),
  );
}

class _CommunityExplore extends StatelessWidget {
  const _CommunityExplore();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final products = [
      (
        'Croissant Butter Classic',
        'Maison Sinar Pagi',
        '24 dari 40 pcs tersedia',
      ),
      (
        'Danish Apel Kayu Manis',
        'Atelier Bu Retno',
        '18 dari 30 porsi tersedia',
      ),
      (
        'Assorted Mini Pastry',
        'Dapur Pastry Lestari',
        '30 dari 36 pcs tersedia',
      ),
      ('Cinnamon Roll Karamel', 'Oven Pak Joko', '12 dari 20 pcs tersedia'),
      ('Fruit Tart Mini', 'Tart Nusantara', '15 dari 24 toples tersedia'),
      ('Pain au Chocolat', 'Maison Sinar Pagi', '40 dari 60 pcs tersedia'),
      ('Almond Croissant', 'Patisserie Sari Rasa', 'Habis'),
      ('Éclair Vanilla Mix', 'Atelier Bu Retno', '35 dari 50 pcs tersedia'),
    ];
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 20, 17, 24),
        children: [
          Text(
            l10n.text('community_search'),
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
              _CommunityFilter(
                label: l10n.text('community_all'),
                selected: true,
              ),
              const _CommunityFilter(label: 'Croissant'),
              const _CommunityFilter(label: 'Pastry Cokelat'),
              const _CommunityFilter(label: 'Danish'),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            l10n.text('community_food_found'),
            style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
          ),
          const SizedBox(height: 8),
          ...products.map(
            (product) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _CommunityListProduct(
                name: product.$1,
                store: product.$2,
                stock: product.$3,
                onTap: () => _openDetail(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CommunityRequests extends StatelessWidget {
  const _CommunityRequests();

  @override
  Widget build(BuildContext context) {
    return const CommunityRequestHistoryScreen(showBackButton: false);
  }
}

class CommunityRequestHistoryScreen extends StatelessWidget {
  const CommunityRequestHistoryScreen({this.showBackButton = true, super.key});

  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: showBackButton
          ? AppBar(
              title: Text(l10n.text('community_request_history')),
              backgroundColor: AppColors.pdfBackground,
            )
          : null,
      body: ListView(
        padding: EdgeInsets.fromLTRB(16, showBackButton ? 8 : 20, 16, 24),
        children: [
          if (!showBackButton)
            Text(
              l10n.text('community_request_history'),
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
            ),
          const SizedBox(height: 12),
          _CommunityHistoryCard(
            name: 'Fruit Tart Mini',
            store: 'Tart Nusantara',
            quantity: '6 toples · Hari ini, 09.15',
            status: l10n.text('community_pending'),
            action: l10n.text('community_view_status'),
            onAction: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const CommunityPickupCodeScreen(),
              ),
            ),
          ),
          _CommunityHistoryCard(
            name: 'Danish Apel Kayu Manis',
            store: 'Atelier Bu Retno',
            quantity: '10 porsi · Hari ini, 08.40',
            status: l10n.text('community_confirmed'),
            action: l10n.text('community_view_pickup'),
            confirmed: true,
            onAction: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    const CommunityPickupCodeScreen(available: true),
              ),
            ),
          ),
          _CommunityHistoryCard(
            name: 'Croissant Butter Classic',
            store: 'Maison Sinar Pagi',
            quantity: '20 pcs · 12 Mei 2025',
            status: l10n.text('community_finished'),
            action: l10n.text('give_rating'),
            confirmed: true,
          ),
        ],
      ),
    );
  }
}

class _CommunityProfile extends StatelessWidget {
  const _CommunityProfile();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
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
                _CommunityProfileMenuItem(
                  icon: Icons.person_outline,
                  label: l10n.text('personal_information'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          const CommunityPersonalInformationScreen(),
                    ),
                  ),
                ),
                _CommunityProfileMenuItem(
                  icon: Icons.receipt_long_outlined,
                  label: l10n.text('order_history'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const CommunityRequestHistoryScreen(),
                    ),
                  ),
                ),
                _CommunityProfileMenuItem(
                  icon: Icons.phone_outlined,
                  label: l10n.text('customer_service'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const CommunitySupportScreen(),
                    ),
                  ),
                ),
                _CommunityProfileMenuItem(
                  icon: Icons.chat_bubble_outline,
                  label: l10n.text('faq'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const CommunityFaqScreen(),
                    ),
                  ),
                ),
                _CommunityProfileMenuItem(
                  icon: Icons.language_outlined,
                  label: l10n.text('language'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const LanguageSettingsScreen(),
                    ),
                  ),
                ),
                _CommunityProfileMenuItem(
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

class _CommunityProfileMenuItem extends StatelessWidget {
  const _CommunityProfileMenuItem({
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

class CommunityPersonalInformationScreen extends StatelessWidget {
  const CommunityPersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _CommunityProfileDetailPage(
      title: l10n.text('personal_information'),
      child: Column(
        children: [
          _CommunityProfileRow(
            icon: Icons.storefront_outlined,
            label: l10n.text('community_responsible'),
            value: 'Bu Rina',
          ),
          _CommunityProfileRow(
            icon: Icons.phone_outlined,
            label: l10n.text('phone'),
            value: '0812-3456-7801',
          ),
          _CommunityProfileRow(
            icon: Icons.location_on_outlined,
            label: l10n.text('address'),
            value: 'Jl. Tubagus Ismail No. 14, Coblong, Bandung',
          ),
          _CommunityProfileRow(
            icon: Icons.search,
            label: l10n.text('community_service_area'),
            value: 'Coblong, Cidadap, Sukajadi',
          ),
        ],
      ),
    );
  }
}

class CommunitySupportScreen extends StatelessWidget {
  const CommunitySupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _CommunityProfileDetailPage(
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

class CommunityFaqScreen extends StatelessWidget {
  const CommunityFaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _CommunityProfileDetailPage(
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

class _CommunityProfileDetailPage extends StatelessWidget {
  const _CommunityProfileDetailPage({required this.title, required this.child});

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

class CommunityProductDetailScreen extends StatelessWidget {
  const CommunityProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _CommunityPage(
      title: l10n.text('community_detail'),
      bottom: _CommunityPrimaryButton(
        label: l10n.text('community_request'),
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CommunityQuantityScreen()),
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 8, 17, 100),
        children: [
          const _CommunityProductHero(),
          const SizedBox(height: 14),
          const Text(
            'Croissant Butter Classic',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          const Text(
            'Maison Sinar Pagi  ·  ⌖ Chiampe las, Bandung · 1,2 km',
            style: TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 18),
          _CommunityInfoCard(
            children: [
              _CommunityDetailLine(
                label: l10n.text('community_available_quantity'),
                value: '24 pcs',
              ),
              _CommunityDetailLine(
                label: l10n.text('unit_price'),
                value: l10n.text('free_price'),
              ),
              Text(
                l10n.text('community_stock_detail'),
                style: TextStyle(color: AppColors.success, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            l10n.text('description'),
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.text('community_food_description'),
            style: const TextStyle(color: AppColors.pdfMuted, height: 1.4),
          ),
          const SizedBox(height: 22),
          Text(
            l10n.text('community_availability'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          _CommunityInfoCard(
            children: [
              _CommunityDetailLine(
                label: l10n.text('community_expiry'),
                value: 'Layak dikonsumsi hingga hari ini pukul 20.00',
              ),
              _CommunityDetailLine(
                label: l10n.text('community_pickup_location'),
                value: 'Maison Sinar Pagi, Jl. Cihampelas No. 112',
              ),
              _CommunityDetailLine(
                label: l10n.text('community_pickup_time'),
                value: 'Hari ini, 17.00 - 19.00',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CommunityQuantityScreen extends StatefulWidget {
  const CommunityQuantityScreen({super.key});

  @override
  State<CommunityQuantityScreen> createState() =>
      _CommunityQuantityScreenState();
}

class _CommunityQuantityScreenState extends State<CommunityQuantityScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _CommunityPage(
      title: l10n.text('community_quantity'),
      bottom: _CommunityPrimaryButton(
        label: l10n.text('community_confirm_request'),
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CommunityConfirmScreen()),
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 8, 17, 90),
        children: [
          _CommunityProductSummary(),
          const SizedBox(height: 26),
          Text(
            l10n.text('community_requested_quantity'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.text('community_available_note'),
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
                    '$quantity pcs',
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
          const SizedBox(height: 10),
          Text(
            l10n
                .text('community_remaining_note')
                .replaceFirst('{count}', '${24 - quantity}'),
            style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
          ),
          const SizedBox(height: 20),
          _CommunityNotice(text: l10n.text('community_quantity_note')),
        ],
      ),
    );
  }
}

class CommunityConfirmScreen extends StatelessWidget {
  const CommunityConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _CommunityPage(
      title: l10n.text('community_confirm_request'),
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _CommunityPrimaryButton(
            label: l10n.text('community_confirm_send'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CommunitySuccessScreen()),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.text('community_change_quantity')),
          ),
        ],
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 8, 17, 110),
        children: [
          Text(
            l10n.text('community_review_request'),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 14),
          _CommunityInfoCard(
            children: [
              _CommunityProductSummary(),
              const Divider(),
              _CommunityDetailLine(
                label: l10n.text('community_requested_quantity'),
                value: '1 pcs',
              ),
              _CommunityDetailLine(
                label: l10n.text('unit_price'),
                value: l10n.text('free_price'),
              ),
              _CommunityDetailLine(
                label: l10n.text('community_pickup_location'),
                value: 'Maison Sinar Pagi, Jl. Cihampelas No. 112',
              ),
              _CommunityDetailLine(
                label: l10n.text('community_pickup_time'),
                value: 'Hari ini, 17.00 - 19.00',
              ),
            ],
          ),
          const SizedBox(height: 14),
          _CommunityNotice(text: l10n.text('community_pickup_after_request')),
        ],
      ),
    );
  }
}

class CommunitySuccessScreen extends StatelessWidget {
  const CommunitySuccessScreen({super.key});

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
                  l10n.text('community_success'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.text('community_success_detail'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.pdfMuted,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 26),
                _CommunityPrimaryButton(
                  label: l10n.text('community_view_pickup'),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          const CommunityPickupCodeScreen(available: true),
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

class CommunityPickupCodeScreen extends StatelessWidget {
  const CommunityPickupCodeScreen({this.available = false, super.key});

  final bool available;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _CommunityPage(
      title: l10n.text('community_pickup_code'),
      bottom: _CommunityPrimaryButton(
        label: l10n.text('community_back_dashboard'),
        onPressed: () =>
            Navigator.of(context).popUntil((route) => route.isFirst),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 8, 17, 90),
        children: [
          _CommunityInfoCard(
            children: [
              _CommunityProductSummary(
                store: available ? 'Atelier Bu Retno' : 'Tart Nusantara',
                name: available ? 'Danish Apel Kayu Manis' : 'Fruit Tart Mini',
              ),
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
                            l10n.text('community_pickup_code').toUpperCase(),
                            style: const TextStyle(
                              color: AppColors.pdfMuted,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'SP-8M2D',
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
                            l10n.text('community_code_unavailable'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.text('community_code_unavailable_detail'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppColors.pdfMuted),
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 12),
              _CommunityDetailLine(
                label: l10n.text('community_responsible'),
                value: available ? 'Atelier Bu Retno' : 'Tart Nusantara',
              ),
              _CommunityDetailLine(
                label: l10n.text('community_pickup_location'),
                value: available
                    ? 'Atelier Bu Retno, Jl. Ir. H. Juanda No. 45'
                    : 'Tart Nusantara, Jl. Purwakarta No. 17',
              ),
              _CommunityDetailLine(
                label: l10n.text('community_pickup_time'),
                value: l10n.text('community_pickup_schedule'),
              ),
            ],
          ),
          if (available) ...[
            const SizedBox(height: 14),
            Text(
              l10n.text('community_pickup_note'),
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }
}

class _CommunityPage extends StatelessWidget {
  const _CommunityPage({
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

class _CommunityNavigationBar extends StatelessWidget {
  const _CommunityNavigationBar({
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

class _CommunityPrimaryButton extends StatelessWidget {
  const _CommunityPrimaryButton({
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

class _CommunityStat extends StatelessWidget {
  const _CommunityStat({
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
        height: 130,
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

class _CommunitySectionTitle extends StatelessWidget {
  const _CommunitySectionTitle({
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

class _CommunityRequestCard extends StatelessWidget {
  const _CommunityRequestCard({
    required this.name,
    required this.store,
    required this.quantity,
    required this.status,
    required this.onTap,
    this.confirmed = false,
  });

  final String name;
  final String store;
  final String quantity;
  final String status;
  final VoidCallback onTap;
  final bool confirmed;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        leading: const _CommunityThumbnail(),
        title: Text(name, style: const TextStyle(fontSize: 14)),
        subtitle: Text(
          '$quantity · $store',
          style: const TextStyle(fontSize: 11),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _CommunityStatus(label: status, confirmed: confirmed),
            const Icon(Icons.chevron_right, size: 18),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}

class _CommunityProductCard extends StatelessWidget {
  const _CommunityProductCard({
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
            const _CommunityThumbnail(height: 125),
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

class _CommunityListProduct extends StatelessWidget {
  const _CommunityListProduct({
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
              const _CommunityThumbnail(height: 105, width: 105),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _CommunityStatus(label: 'Segera diambil'),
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
                      '⌖ Bandung · 2,4 km',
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

class _CommunityHistoryCard extends StatelessWidget {
  const _CommunityHistoryCard({
    required this.name,
    required this.store,
    required this.quantity,
    required this.status,
    required this.action,
    this.confirmed = false,
    this.onAction,
  });

  final String name;
  final String store;
  final String quantity;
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
                const _CommunityThumbnail(height: 57, width: 57),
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
                        quantity,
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
            _CommunityStatus(label: status, confirmed: confirmed),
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

class _CommunityStatus extends StatelessWidget {
  const _CommunityStatus({required this.label, this.confirmed = false});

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

class _CommunityThumbnail extends StatelessWidget {
  const _CommunityThumbnail({this.width = 62, this.height = 62});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFFFD6B8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.bakery_dining,
        color: Color(0xFF8C4528),
        size: 30,
      ),
    );
  }
}

class _CommunityFilter extends StatelessWidget {
  const _CommunityFilter({required this.label, this.selected = false});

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

class _CommunityInfoCard extends StatelessWidget {
  const _CommunityInfoCard({required this.children});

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

class _CommunityDetailLine extends StatelessWidget {
  const _CommunityDetailLine({required this.label, required this.value});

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

class _CommunityProductHero extends StatelessWidget {
  const _CommunityProductHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 270,
      decoration: BoxDecoration(
        color: const Color(0xFFFFD6B8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Icon(
        Icons.bakery_dining,
        color: Color(0xFF8C4528),
        size: 100,
      ),
    );
  }
}

class _CommunityProductSummary extends StatelessWidget {
  const _CommunityProductSummary({
    this.name = 'Croissant Butter Classic',
    this.store = 'Maison Sinar Pagi',
  });

  final String name;
  final String store;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _CommunityThumbnail(height: 70, width: 70),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontSize: 15)),
              Text(
                store,
                style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
              const Text(
                '24 dari 40 pcs tersedia',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CommunityNotice extends StatelessWidget {
  const _CommunityNotice({required this.text});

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

class _CommunityProfileRow extends StatelessWidget {
  const _CommunityProfileRow({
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
