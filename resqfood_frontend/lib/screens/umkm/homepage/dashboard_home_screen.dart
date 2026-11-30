part of '../../umkm_home_screen.dart';

class _DashboardPage extends StatefulWidget {
  const _DashboardPage({super.key, this.onGoToProduction});

  final VoidCallback? onGoToProduction;

  @override
  State<_DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<_DashboardPage> {
  final productionApi = ProductionApi();
  final statusApi = DailySalesStatusApi();
  String ownerName = '';
  String storeName = '';
  String? storeImage;
  int producedToday = 0;
  int soldToday = 0;
  int remainingToday = 0;
  bool summaryLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAccount();
    _loadSummary();
  }

  String get today {
    final now = DateTime.now();
    String twoDigits(int value) => value.toString().padLeft(2, '0');
    return '${now.year}-${twoDigits(now.month)}-${twoDigits(now.day)}';
  }

  Future<void> _loadSummary() async {
    try {
      final results = await Future.wait([
        productionApi.index(),
        statusApi.index(today),
      ]);
      final productions = (results[0] as List<ProductionPlan>)
          .where((item) => item.productionDate == today)
          .toList();
      final statuses = results[1] as List<DailySalesStatus>;
      if (!mounted) return;
      setState(() {
        producedToday = productions.fold(0, (total, item) => total + item.quantity);
        soldToday = statuses.fold(0, (total, item) => total + item.soldQuantity);
        remainingToday = statuses.fold(0, (total, item) => total + item.remainingQuantity);
        summaryLoading = false;
      });
    } catch (_) {
      if (mounted) setState(() => summaryLoading = false);
    }
  }

  Future<void> _openSalesStatus() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => _DailySalesStatusPage(statusDate: today)),
    );
    _loadSummary();
  }

  Future<void> _loadAccount() async {
    final preferences = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      ownerName = preferences.getString('resqfood.account_full_name') ?? '';
      storeName = preferences.getString('resqfood.account_store_name') ?? '';
      storeImage = preferences.getString('resqfood.account_store_image');
    });
  }

  String get firstName {
    final trimmed = ownerName.trim();
    if (trimmed.isEmpty) return 'Pemilik';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 21,
              backgroundColor: Colors.white,
              backgroundImage: storeImage != null && storeImage!.isNotEmpty
                  ? (storeImage!.startsWith('http://') || storeImage!.startsWith('https://')
                      ? NetworkImage(storeImage!)
                      : FileImage(File(storeImage!)))
                  : null,
              child: storeImage == null || storeImage!.isEmpty
                  ? const Icon(Icons.storefront_outlined, color: AppColors.pdfOrange, size: 24)
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selamat Datang, $firstName',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    storeName.isEmpty ? 'Nama Toko' : storeName,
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
                value: summaryLoading ? '-' : '$producedToday pcs',
                label: l10n.text('produced'),
                color: Color(0xFFE6F0FF),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _OverviewCard(
                icon: Icons.shopping_cart_outlined,
                value: summaryLoading ? '-' : '$soldToday pcs',
                label: l10n.text('sold'),
                color: Color(0xFFE4FAF1),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _OverviewCard(
                icon: Icons.receipt_long_outlined,
                value: summaryLoading ? '-' : '$remainingToday pcs',
                label: l10n.text('remaining'),
                color: Color(0xFFFFEEE8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _ProductionActionButton(
          icon: Icons.edit_note_outlined,
          label: 'Perbarui Status Penjualan',
          onPressed: _openSalesStatus,
        ),
        const SizedBox(height: 20),
        _DashboardHeader(
          title: 'Rekomendasi Produksi',
          action: 'Lihat Semua',
            onTap: widget.onGoToProduction,
        ),
        const SizedBox(height: 10),
        _DashboardRecommendationBanner(
          productName: 'Choco Croissant',
          recommendedQty: 28,
          category: 'Pastry',
          reason: 'Estimasi berbasis tren harian & histori surplus untuk meminimalkan food waste.',
          onTap: widget.onGoToProduction,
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
