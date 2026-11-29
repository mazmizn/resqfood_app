part of '../umkm_home_screen.dart';

class UmkmHomeScreen extends StatefulWidget {
  const UmkmHomeScreen({super.key});

  @override
  State<UmkmHomeScreen> createState() => _UmkmHomeScreenState();
}

class _UmkmHomeScreenState extends State<UmkmHomeScreen> {
  int selectedIndex = 0;
  final tabs = const ['Home', 'Production', 'Sales', 'Rescue', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            _DashboardPage(
              onGoToProduction: () => setState(() => selectedIndex = 1),
            ),
            const _ProductionPage(),
            const _SalesPage(),
            const _RescuePage(),
            const _ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: _PdfNavigationBar(
        selectedIndex: selectedIndex,
        onSelected: (index) => setState(() => selectedIndex = index),
      ),
    );
  }
}

class _DashboardPage extends StatelessWidget {
  const _DashboardPage({super.key, this.onGoToProduction});

  final VoidCallback? onGoToProduction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 21,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.bakery_dining_outlined,
                color: AppColors.pdfOrange,
                size: 24,
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sweet Crumbs',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Bogor, Indonesia',
                    style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
                  ),
                ],
              ),
            ),
            _RoundIcon(
              icon: Icons.notifications_none_rounded,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const _NotificationsPage()),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          l10n.text('good_afternoon'),
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w500),
        ),
        Text(
          l10n.text('bakery_update'),
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: l10n.text('search'),
                  prefixIcon: const Icon(Icons.search, size: 21),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: .7),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const _RoundIcon(icon: Icons.tune_rounded),
          ],
        ),
        const SizedBox(height: 22),
        _DashboardHeader(
          title: l10n.text('todays_overview'),
          action: l10n.text('view_detail'),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _OverviewCard(
                icon: Icons.bar_chart_rounded,
                value: '65 pcs',
                label: l10n.text('produced'),
                color: Color(0xFFE6F0FF),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _OverviewCard(
                icon: Icons.shopping_cart_outlined,
                value: '53 pcs',
                label: l10n.text('sold'),
                color: Color(0xFFE4FAF1),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _OverviewCard(
                icon: Icons.receipt_long_outlined,
                value: '12 pcs',
                label: l10n.text('remaining'),
                color: Color(0xFFFFEEE8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _DashboardHeader(
          title: 'Rekomendasi Produksi Cerdas',
          action: 'Lihat Semua',
          onTap: onGoToProduction,
        ),
        const SizedBox(height: 10),
        _DashboardRecommendationBanner(
          productName: 'Choco Croissant',
          recommendedQty: 28,
          category: 'Pastry',
          reason: 'Estimasi berbasis tren harian & histori surplus untuk meminimalkan food waste.',
          onTap: onGoToProduction,
        ),
        const SizedBox(height: 22),
        _DashboardHeader(
          title: l10n.text('food_rescue'),
          action: l10n.text('view_all'),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _FoodCard(
                title: 'Choco Croissant',
                quantity: '5 pcs',
                time: '${l10n.text('made_at')} 9:00',
                color: const Color(0xFFF4D2B0),
                icon: Icons.bakery_dining,
                onTap: () => _message(context, 'Choco Croissant dipilih'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _FoodCard(
                title: 'Raspberry Danish',
                quantity: '2 pcs',
                time: '${l10n.text('made_at')} 9:00',
                color: const Color(0xFFFFD3C4),
                icon: Icons.cookie_outlined,
                onTap: () => _message(context, 'Raspberry Danish dipilih'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
