import 'package:flutter/material.dart';

import '../localization/app_localizations.dart';
import '../theme/app_theme.dart';
import 'language_selection_screen.dart';
import 'umkm_home_screen.dart';

class BuyerHomeScreen extends StatefulWidget {
  const BuyerHomeScreen({super.key});

  @override
  State<BuyerHomeScreen> createState() => _BuyerHomeScreenState();
}

class _BuyerHomeScreenState extends State<BuyerHomeScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = [
      _BuyerDashboard(
        onExplore: () => setState(() => selectedTab = 1),
        onOrders: () => setState(() => selectedTab = 2),
      ),
      const _BuyerExplore(),
      const _BuyerOrders(),
      const _BuyerProfile(),
    ];
    final labels = [
      l10n.text('buyer_home'),
      l10n.text('buyer_explore'),
      l10n.text('buyer_orders'),
      l10n.text('buyer_profile'),
    ];
    return Scaffold(
      body: IndexedStack(index: selectedTab, children: pages),
      bottomNavigationBar: _BuyerNavigationBar(
        selectedIndex: selectedTab,
        labels: labels,
        onSelected: (index) => setState(() => selectedTab = index),
      ),
    );
  }
}

class _BuyerDashboard extends StatelessWidget {
  const _BuyerDashboard({required this.onExplore, required this.onOrders});

  final VoidCallback onExplore;
  final VoidCallback onOrders;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(17, 18, 17, 20),
        children: [
          _BuyerUserHeader(
            onNotificationsPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const BuyerNotificationsScreen(),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            l10n.text('buyer_label'),
            style: const TextStyle(
              color: AppColors.pdfOrange,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.text('buyer_greeting'),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.text('buyer_subtitle'),
            style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
          ),
          const SizedBox(height: 14),
          _BuyerPrimaryButton(
            icon: Icons.search_rounded,
            label: l10n.text('search_surplus'),
            onPressed: onExplore,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _StatCard(
                icon: Icons.schedule_rounded,
                value: '2',
                label: l10n.text('active_orders'),
                color: AppColors.info,
              ),
              _StatCard(
                icon: Icons.check_circle_outline_rounded,
                value: '2',
                label: l10n.text('completed_orders'),
                suffix: l10n.text('times'),
                color: AppColors.success,
              ),
              _StatCard(
                icon: Icons.shopping_bag_outlined,
                value: '38',
                label: l10n.text('pastry_value'),
                suffix: 'rb',
                color: AppColors.pdfOrange,
              ),
            ],
          ),
          const SizedBox(height: 24),
          _OrderActivityCard(onSeeAll: onOrders),
          const SizedBox(height: 24),
          _RecommendationSection(onSeeAll: onExplore),
        ],
      ),
    );
  }
}

class _BuyerUserHeader extends StatelessWidget {
  const _BuyerUserHeader({required this.onNotificationsPressed});

  final VoidCallback onNotificationsPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: Color(0xFFFFE1D2),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person_outline, color: AppColors.pdfOrange),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Alya Putri', style: TextStyle(fontWeight: FontWeight.w600)),
              Text(
                'Bandung, Jawa Barat',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onNotificationsPressed,
          icon: const Icon(Icons.notifications_none_rounded),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
    this.suffix,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;
  final String? suffix;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 108,
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x11000000),
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 15, color: color),
            const Spacer(),
            Text(
              label,
              style: const TextStyle(fontSize: 10, color: AppColors.pdfMuted),
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (suffix != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 3, bottom: 3),
                    child: Text(suffix!, style: const TextStyle(fontSize: 10)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderActivityCard extends StatelessWidget {
  const _OrderActivityCard({required this.onSeeAll});

  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 16, 15, 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0E9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.text('order_activity'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                l10n.text('active_count'),
                style: const TextStyle(color: AppColors.info, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _ActivityRow(
            title: 'Cinnamon Roll Cream Cheese',
            detail: '2 pcs · Rp 30.000',
            status: l10n.text('waiting'),
            statusColor: AppColors.warning,
          ),
          const SizedBox(height: 8),
          _ActivityRow(
            title: l10n.text('croissant'),
            detail: '2 pcs · Rp 24.000',
            status: l10n.text('confirmed'),
            statusColor: AppColors.info,
          ),
          const SizedBox(height: 10),
          InkWell(
            onTap: onSeeAll,
            child: Text(
              l10n.text('see_all_orders'),
              style: const TextStyle(
                color: AppColors.info,
                fontSize: 12,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.title,
    required this.detail,
    required this.status,
    required this.statusColor,
  });

  final String title;
  final String detail;
  final String status;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFFFFD6B8),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.bakery_dining_outlined,
              color: AppColors.pdfOrange,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  detail,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.pdfMuted,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: TextStyle(
                    fontSize: 9,
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.pdfMuted),
        ],
      ),
    );
  }
}

class _RecommendationSection extends StatelessWidget {
  const _RecommendationSection({required this.onSeeAll});

  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final products = [
      (l10n.text('croissant'), 'Maison Croissant', 'Rp 12.000'),
      (l10n.text('pain_au_chocolat'), 'Atelier Roti Kita', 'Rp 5.000'),
      (l10n.text('danish'), 'Berry Bakehouse', 'Rp 10.000'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.text('daily_pastry_recommendation'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            InkWell(
              onTap: onSeeAll,
              child: Text(
                l10n.text('see_all'),
                style: const TextStyle(color: AppColors.info, fontSize: 11),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 190,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (_, index) => _ProductCard(product: products[index]),
          ),
        ),
      ],
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final (String, String, String) product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) =>
              BuyerProductDetailScreen(name: product.$1, price: product.$3),
        ),
      ),
      child: SizedBox(
        width: 126,
        child: Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  color: const Color(0xFFD8A578),
                  child: const Center(
                    child: Icon(
                      Icons.bakery_dining_rounded,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 7),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.$1,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      product.$2,
                      style: const TextStyle(
                        fontSize: 9,
                        color: AppColors.pdfMuted,
                      ),
                    ),
                    Text(product.$3, style: const TextStyle(fontSize: 10)),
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

class _BuyerExplore extends StatelessWidget {
  const _BuyerExplore();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final products = [
      l10n.text('croissant'),
      l10n.text('pain_au_chocolat'),
      l10n.text('danish'),
      l10n.text('eclair'),
      'Cinnamon Roll Cream Cheese',
    ];
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 20),
        children: [
          Text(
            l10n.text('buyer_explore'),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 14),
          TextField(
            decoration: InputDecoration(
              hintText: l10n.text('search_pastry_bakery'),
              prefixIcon: const Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(label: l10n.text('all_filter'), selected: true),
                _FilterChip(label: 'Croissant'),
                _FilterChip(label: 'Pastry Cokelat'),
                _FilterChip(label: 'Danish'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.text('found_items'),
            style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
          ),
          const SizedBox(height: 8),
          ...products.map(
            (product) => _ExploreProduct(
              name: product,
              price: 'Rp 12.000',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BuyerProductDetailScreen(
                    name: product,
                    price: 'Rp 12.000',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? AppColors.secondary : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected ? AppColors.secondary : AppColors.pdfBorder,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : AppColors.pdfText,
          fontSize: 11,
        ),
      ),
    );
  }
}

class _ExploreProduct extends StatelessWidget {
  const _ExploreProduct({
    required this.name,
    required this.price,
    required this.onTap,
  });

  final String name;
  final String price;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
          boxShadow: const [
            BoxShadow(
              color: Color(0x10000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: const Color(0xFFD8A578),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.bakery_dining_rounded,
                color: Colors.white,
                size: 36,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.text('available'),
                    style: const TextStyle(
                      color: AppColors.success,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Text(
                    'Maison Croissant',
                    style: TextStyle(color: AppColors.pdfMuted, fontSize: 10),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 12,
                        color: AppColors.pdfMuted,
                      ),
                      const Text(
                        ' Bandung, 1.1 km',
                        style: TextStyle(
                          color: AppColors.pdfMuted,
                          fontSize: 9,
                        ),
                      ),
                      const Spacer(),
                      Text(price, style: const TextStyle(fontSize: 11)),
                    ],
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

class _BuyerOrders extends StatelessWidget {
  const _BuyerOrders();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 20),
        children: [
          Text(
            l10n.text('buyer_orders'),
            style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: _OrderFilter(
                  label: l10n.text('all_filter'),
                  selected: true,
                ),
              ),
              Expanded(child: _OrderFilter(label: l10n.text('active_orders'))),
              Expanded(child: _OrderFilter(label: l10n.text('finished'))),
            ],
          ),
          const SizedBox(height: 14),
          _OrderCard(
            title: 'Cinnamon Roll Cream Cheese',
            detail: 'Maison Cerita\n2 pcs · Hari ini, 10.20',
            price: 'Rp 30.000',
            status: l10n.text('waiting'),
            action: l10n.text('view_order_status'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BuyerOrderStatusScreen()),
            ),
          ),
          _OrderCard(
            title: l10n.text('croissant'),
            detail: 'Maison Croissant\n2 pcs · Hari ini, 08.45',
            price: 'Rp 24.000',
            status: l10n.text('confirmed'),
            action: l10n.text('pickup_code'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BuyerPickupCodeScreen()),
            ),
          ),
          _OrderCard(
            title: l10n.text('pain_au_chocolat'),
            detail: 'Atelier Roti Kita\n4 pcs · 12 Mei 2025',
            price: 'Rp 20.000',
            status: l10n.text('finished'),
            action: l10n.text('give_rating'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const BuyerReviewScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderFilter extends StatelessWidget {
  const _OrderFilter({required this.label, this.selected = false});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: BoxDecoration(
        color: selected ? Colors.white : const Color(0xFFEDEDED),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 11),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({
    required this.title,
    required this.detail,
    required this.price,
    required this.status,
    required this.action,
    required this.onPressed,
  });

  final String title;
  final String detail;
  final String price;
  final String status;
  final String action;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD8A578),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.bakery_dining_rounded,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        detail,
                        style: const TextStyle(
                          color: AppColors.pdfMuted,
                          fontSize: 10,
                        ),
                      ),
                      Text(
                        status,
                        style: const TextStyle(
                          color: AppColors.info,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(price, style: const TextStyle(fontSize: 11)),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: onPressed,
                child: Text(action, style: const TextStyle(fontSize: 10)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BuyerProductDetailScreen extends StatelessWidget {
  const BuyerProductDetailScreen({
    required this.name,
    required this.price,
    super.key,
  });

  final String name;
  final String price;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(l10n.text('product_detail')),
        backgroundColor: AppColors.pdfBackground,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(17, 0, 17, 24),
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              color: const Color(0xFFD8A578),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.bakery_dining_rounded,
              color: Colors.white,
              size: 72,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _BuyerTag(label: 'Croissant', color: AppColors.info),
              _BuyerTag(
                label: l10n.text('available'),
                color: AppColors.success,
              ),
              _BuyerTag(
                label: l10n.text('ready_to_order'),
                color: AppColors.warning,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w500),
          ),
          Text(
            price,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          const Text(
            'Maison Croissant  ·  Dago, Bandung · 1,1 km',
            style: TextStyle(color: AppColors.pdfMuted, fontSize: 11),
          ),
          const SizedBox(height: 16),
          _BuyerInfoCard(
            children: [
              Text(l10n.text('in_stock'), style: const TextStyle(fontSize: 11)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Text(
                    '14',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                  const Text(' pcs'),
                  const Spacer(),
                  Text(
                    l10n.text('ready_to_order'),
                    style: const TextStyle(
                      color: AppColors.success,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: .58,
                minHeight: 4,
                color: AppColors.success,
                backgroundColor: AppColors.pdfBorder,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 5),
              Text(
                l10n.text('stock_remaining'),
                style: const TextStyle(color: AppColors.pdfMuted, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            l10n.text('description'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 5),
          Text(
            l10n.text('product_description'),
            style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
          ),
          const SizedBox(height: 14),
          _BuyerInfoCard(
            children: [
              _InfoLine(
                icon: Icons.schedule_outlined,
                label: l10n.text('availability_info'),
                value: l10n.text('available_until'),
              ),
              _InfoLine(
                icon: Icons.location_on_outlined,
                label: l10n.text('pickup_location'),
                value: 'Maison Croissant, Jl. Ir. H. Juanda No. 38',
              ),
              _InfoLine(
                icon: Icons.access_time_outlined,
                label: l10n.text('pickup_time'),
                value: 'Hari ini, 17.00 - 20.00',
              ),
            ],
          ),
          const SizedBox(height: 18),
          _BuyerPrimaryButton(
            icon: Icons.shopping_bag_outlined,
            label: l10n.text('order_now'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => BuyerQuantityScreen(name: name, price: price),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BuyerTag extends StatelessWidget {
  const _BuyerTag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 9)),
    );
  }
}

class _BuyerInfoCard extends StatelessWidget {
  const _BuyerInfoCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icon, color: AppColors.pdfOrange, size: 18),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.pdfMuted,
                    fontSize: 9,
                  ),
                ),
                Text(value, style: const TextStyle(fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BuyerQuantityScreen extends StatefulWidget {
  const BuyerQuantityScreen({
    required this.name,
    required this.price,
    super.key,
  });

  final String name;
  final String price;

  @override
  State<BuyerQuantityScreen> createState() => _BuyerQuantityScreenState();
}

class _BuyerQuantityScreenState extends State<BuyerQuantityScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(l10n.text('pastry_order')),
        backgroundColor: AppColors.pdfBackground,
      ),
      body: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          _BuyerOrderSummary(name: widget.name, price: widget.price),
          const SizedBox(height: 18),
          Text(
            l10n.text('order_quantity'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.text('stock_after_order'),
            style: const TextStyle(color: AppColors.pdfMuted, fontSize: 10),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              IconButton(
                onPressed: quantity > 1
                    ? () => setState(() => quantity--)
                    : null,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.pdfMuted),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text('$quantity pcs', textAlign: TextAlign.center),
                ),
              ),
              IconButton(
                onPressed: quantity < 14
                    ? () => setState(() => quantity++)
                    : null,
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _BuyerPriceCard(price: widget.price, quantity: quantity),
          const SizedBox(height: 12),
          _BuyerNotice(text: l10n.text('no_online_payment')),
          const SizedBox(height: 28),
          _BuyerPrimaryButton(
            icon: Icons.check_rounded,
            label: l10n.text('confirm_order'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => BuyerConfirmOrderScreen(
                  name: widget.name,
                  price: widget.price,
                  quantity: quantity,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BuyerOrderSummary extends StatelessWidget {
  const _BuyerOrderSummary({required this.name, required this.price});

  final String name;
  final String price;

  @override
  Widget build(BuildContext context) {
    return _BuyerInfoCard(
      children: [
        Row(
          children: [
            const Icon(
              Icons.bakery_dining_rounded,
              color: AppColors.pdfOrange,
              size: 40,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const Text(
                    'Maison Croissant',
                    style: TextStyle(color: AppColors.pdfMuted, fontSize: 10),
                  ),
                  Text('$price / pcs', style: const TextStyle(fontSize: 11)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BuyerPriceCard extends StatelessWidget {
  const _BuyerPriceCard({required this.price, required this.quantity});

  final String price;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _BuyerInfoCard(
      children: [
        _PriceLine(label: l10n.text('unit_price'), value: price),
        const Divider(),
        _PriceLine(
          label: l10n.text('total_price'),
          value: quantity == 1 ? price : 'Rp ${quantity * 12000}.000',
          emphasized: true,
        ),
      ],
    );
  }
}

class _PriceLine extends StatelessWidget {
  const _PriceLine({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(label, style: TextStyle(fontSize: emphasized ? 13 : 11)),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: emphasized ? 14 : 11,
            fontWeight: emphasized ? FontWeight.w600 : null,
          ),
        ),
      ],
    );
  }
}

class _BuyerNotice extends StatelessWidget {
  const _BuyerNotice({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF2FF),
        border: Border.all(color: AppColors.info),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: AppColors.info, size: 17),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 10))),
        ],
      ),
    );
  }
}

class BuyerConfirmOrderScreen extends StatelessWidget {
  const BuyerConfirmOrderScreen({
    required this.name,
    required this.price,
    required this.quantity,
    super.key,
  });

  final String name;
  final String price;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(l10n.text('confirm_order')),
        backgroundColor: AppColors.pdfBackground,
      ),
      body: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          Text(
            l10n.text('review_order'),
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 14),
          _BuyerInfoCard(
            children: [
              _BuyerOrderSummary(name: name, price: price),
              const Divider(),
              _PriceLine(label: l10n.text('unit_price'), value: price),
              _PriceLine(
                label: l10n.text('order_quantity'),
                value: '$quantity pcs',
              ),
              _PriceLine(
                label: l10n.text('total_price'),
                value: quantity == 1 ? price : 'Rp ${quantity * 12000}.000',
                emphasized: true,
              ),
              const Divider(),
              _InfoLine(
                icon: Icons.location_on_outlined,
                label: l10n.text('pickup_location'),
                value: 'Maison Croissant, Jl. Ir. H. Juanda No. 38',
              ),
              _InfoLine(
                icon: Icons.access_time_outlined,
                label: l10n.text('pickup_time'),
                value: 'Hari ini, 17.00 - 20.00',
              ),
            ],
          ),
          const SizedBox(height: 14),
          _BuyerNotice(text: l10n.text('no_online_payment')),
          const SizedBox(height: 24),
          _BuyerPrimaryButton(
            icon: Icons.check_rounded,
            label: l10n.text('confirm_order'),
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => const BuyerOrderSuccessScreen(),
              ),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.text('change_order')),
          ),
        ],
      ),
    );
  }
}

class BuyerOrderSuccessScreen extends StatelessWidget {
  const BuyerOrderSuccessScreen({super.key});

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
                  radius: 32,
                  backgroundColor: AppColors.success,
                  child: Icon(
                    Icons.check_rounded,
                    color: Colors.black,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  l10n.text('order_created'),
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.text('order_created_detail'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.pdfMuted,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 10),
                const Text('Rp 12.000', style: TextStyle(fontSize: 15)),
                const SizedBox(height: 22),
                _BuyerPrimaryButton(
                  icon: Icons.lock_outline,
                  label: l10n.text('view_pickup_code'),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const BuyerPickupCodeScreen(),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.of(context).popUntil((route) => route.isFirst),
                  child: Text(l10n.text('view_order')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BuyerOrderStatusScreen extends StatelessWidget {
  const BuyerOrderStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(l10n.text('view_order_status')),
        backgroundColor: AppColors.pdfBackground,
      ),
      body: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          _BuyerInfoCard(
            children: [
              _BuyerOrderSummary(
                name: 'Cinnamon Roll Cream Cheese',
                price: 'Rp 30.000',
              ),
              const SizedBox(height: 12),
              _BuyerTag(label: l10n.text('waiting'), color: AppColors.warning),
              const SizedBox(height: 12),
              Text(
                l10n.text('order_waiting_confirmation'),
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _BuyerPrimaryButton(
            icon: Icons.arrow_back_rounded,
            label: l10n.text('back_to_orders'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class BuyerPickupCodeScreen extends StatelessWidget {
  const BuyerPickupCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(l10n.text('pickup_code')),
        backgroundColor: AppColors.pdfBackground,
      ),
      body: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          _BuyerInfoCard(
            children: [
              _BuyerOrderSummary(
                name: l10n.text('croissant'),
                price: 'Rp 24.000',
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.pdfBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      l10n.text('pickup_code'),
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.pdfMuted,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'BH-8M2D',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 3,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.copy, size: 14),
                      label: Text(l10n.text('copy_code')),
                    ),
                  ],
                ),
              ),
              _InfoLine(
                icon: Icons.store_outlined,
                label: 'Nama UMKM',
                value: 'Maison Croissant',
              ),
              _InfoLine(
                icon: Icons.location_on_outlined,
                label: l10n.text('pickup_location'),
                value: 'Maison Croissant, Jl. Ir. H. Juanda No. 38',
              ),
              _InfoLine(
                icon: Icons.access_time_outlined,
                label: l10n.text('pickup_time'),
                value: 'Hari ini, 17.00 - 20.00',
              ),
            ],
          ),
          const SizedBox(height: 16),
          _BuyerPrimaryButton(
            icon: Icons.arrow_back_rounded,
            label: l10n.text('back_to_orders'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class BuyerReviewScreen extends StatefulWidget {
  const BuyerReviewScreen({super.key});

  @override
  State<BuyerReviewScreen> createState() => _BuyerReviewScreenState();
}

class _BuyerReviewScreenState extends State<BuyerReviewScreen> {
  int rating = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(l10n.text('rate_order')),
        backgroundColor: AppColors.pdfBackground,
      ),
      body: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          _BuyerOrderSummary(
            name: l10n.text('pain_au_chocolat'),
            price: 'Rp 20.000',
          ),
          const SizedBox(height: 22),
          Text(
            l10n.text('rate_order'),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
              (index) => IconButton(
                onPressed: () => setState(() => rating = index + 1),
                icon: Icon(
                  index < rating
                      ? Icons.star_rounded
                      : Icons.star_border_rounded,
                  color: AppColors.warning,
                  size: 35,
                ),
              ),
            ),
          ),
          TextField(
            maxLines: 4,
            decoration: InputDecoration(hintText: l10n.text('write_review')),
          ),
          const SizedBox(height: 18),
          _BuyerPrimaryButton(
            icon: Icons.send_rounded,
            label: l10n.text('submit_review'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _BuyerProfile extends StatelessWidget {
  const _BuyerProfile();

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
                _BuyerProfileMenuItem(
                  icon: Icons.person_outline,
                  label: l10n.text('personal_information'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const BuyerPersonalInformationScreen(),
                    ),
                  ),
                ),
                _BuyerProfileMenuItem(
                  icon: Icons.receipt_long_outlined,
                  label: l10n.text('order_history'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const BuyerOrderHistoryScreen(),
                    ),
                  ),
                ),
                _BuyerProfileMenuItem(
                  icon: Icons.phone_outlined,
                  label: l10n.text('customer_service'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const BuyerCustomerServiceScreen(),
                    ),
                  ),
                ),
                _BuyerProfileMenuItem(
                  icon: Icons.chat_bubble_outline,
                  label: l10n.text('faq'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const BuyerFaqScreen()),
                  ),
                ),
                _BuyerProfileMenuItem(
                  icon: Icons.language_outlined,
                  label: l10n.text('language'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const LanguageSettingsScreen(),
                    ),
                  ),
                ),
                _BuyerProfileMenuItem(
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

class _BuyerProfileMenuItem extends StatelessWidget {
  const _BuyerProfileMenuItem({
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

class BuyerPersonalInformationScreen extends StatelessWidget {
  const BuyerPersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _BuyerProfileDetailScaffold(
      title: l10n.text('personal_information'),
      child: Column(
        children: [
          _BuyerDetailRow(label: l10n.text('name'), value: 'Alya Putri'),
          _BuyerDetailRow(label: l10n.text('phone'), value: '0812-7700-5412'),
          _BuyerDetailRow(
            label: l10n.text('address'),
            value: 'Jl. Sangkuriang No. 18, Coblong, Bandung',
          ),
          const SizedBox(height: 8),
          Text(
            l10n.text('buyer_personal_subtitle'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
        ],
      ),
    );
  }
}

class BuyerOrderHistoryScreen extends StatelessWidget {
  const BuyerOrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _BuyerProfileDetailScaffold(
      title: l10n.text('order_history'),
      child: Column(
        children: [
          _BuyerOrderSummary(name: l10n.text('croissant'), price: 'Rp 24.000'),
          const SizedBox(height: 12),
          _BuyerTag(label: l10n.text('waiting'), color: AppColors.warning),
          const SizedBox(height: 12),
          Text(
            l10n.text('order_waiting_confirmation'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
        ],
      ),
    );
  }
}

class BuyerCustomerServiceScreen extends StatelessWidget {
  const BuyerCustomerServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _BuyerProfileDetailScaffold(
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
            l10n.text('buyer_customer_subtitle'),
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 18),
          SelectableText(
            l10n.text('support_email'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class BuyerFaqScreen extends StatelessWidget {
  const BuyerFaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _BuyerProfileDetailScaffold(
      title: l10n.text('faq'),
      child: Column(
        children: [
          Text(
            l10n.text('buyer_faq_subtitle'),
            style: const TextStyle(color: AppColors.pdfMuted),
          ),
          const SizedBox(height: 12),
          _BuyerFaqItem(
            question: l10n.text('buyer_faq_order'),
            answer: l10n.text('buyer_faq_order_answer'),
          ),
          _BuyerFaqItem(
            question: l10n.text('buyer_faq_pickup'),
            answer: l10n.text('buyer_faq_pickup_answer'),
          ),
        ],
      ),
    );
  }
}

class _BuyerProfileDetailScaffold extends StatelessWidget {
  const _BuyerProfileDetailScaffold({required this.title, required this.child});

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
            child: Padding(padding: const EdgeInsets.all(18), child: child),
          ),
        ],
      ),
    );
  }
}

class _BuyerDetailRow extends StatelessWidget {
  const _BuyerDetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        label,
        style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
      ),
      subtitle: Text(value),
    );
  }
}

class _BuyerFaqItem extends StatelessWidget {
  const _BuyerFaqItem({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text(question, style: const TextStyle(fontSize: 13)),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              answer,
              style: const TextStyle(color: AppColors.pdfMuted, height: 1.4),
            ),
          ),
        ),
      ],
    );
  }
}

class _BuyerNavigationBar extends StatelessWidget {
  const _BuyerNavigationBar({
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
                          fontWeight: FontWeight.w500,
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

class BuyerNotificationsScreen extends StatelessWidget {
  const BuyerNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        title: Text(l10n.text('buyer_notifications')),
        backgroundColor: AppColors.pdfBackground,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(17, 8, 17, 20),
        children: [
          _BuyerNotificationTile(
            icon: Icons.check_circle_outline_rounded,
            color: AppColors.info,
            title: l10n.text('notification_order_confirmed'),
            detail: l10n.text('notification_order_confirmed_detail'),
          ),
          _BuyerNotificationTile(
            icon: Icons.local_offer_outlined,
            color: AppColors.pdfOrange,
            title: l10n.text('notification_new_recommendation'),
            detail: l10n.text('notification_new_recommendation_detail'),
          ),
          _BuyerNotificationTile(
            icon: Icons.star_border_rounded,
            color: AppColors.warning,
            title: l10n.text('notification_review_reminder'),
            detail: l10n.text('notification_review_reminder_detail'),
          ),
        ],
      ),
    );
  }
}

class _BuyerNotificationTile extends StatelessWidget {
  const _BuyerNotificationTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.detail,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: color.withAlpha(25),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontSize: 13)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(detail, style: const TextStyle(fontSize: 11)),
        ),
      ),
    );
  }
}

class _BuyerPrimaryButton extends StatelessWidget {
  const _BuyerPrimaryButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 42,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 17),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      ),
    );
  }
}
