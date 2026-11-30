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
  List<ProductionPlan> productions = [];
  List<DailySalesStatus> statuses = [];
  int producedToday = 0;
  int soldToday = 0;
  int remainingToday = 0;
  bool summaryLoading = true;
  bool storeClosed = false;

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
      final results = await Future.wait([productionApi.index(), statusApi.index(today), StoreDayStatus.isClosed(today)]);
      final loadedProductions = (results[0] as List<ProductionPlan>).where((item) => item.productionDate == today).toList();
      final loadedStatuses = results[1] as List<DailySalesStatus>;
      if (!mounted) return;
      setState(() {
        productions = loadedProductions;
        statuses = loadedStatuses;
        storeClosed = results[2] as bool;
        producedToday = loadedProductions.fold(0, (total, item) => total + item.quantity);
        soldToday = loadedStatuses.fold(0, (total, item) => total + item.soldQuantity);
        remainingToday = loadedStatuses.fold(0, (total, item) => total + item.remainingQuantity);
        summaryLoading = false;
      });
    } catch (_) {
      if (mounted) setState(() => summaryLoading = false);
    }
  }

  Future<void> _openSalesStatus() async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => _DailySalesStatusPage(statusDate: today)));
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

  String get firstName => ownerName.trim().isEmpty ? 'Pemilik' : ownerName.trim().split(RegExp(r'\s+')).first;

  DailySalesStatus? _statusFor(String productionId) => statuses.where((item) => item.productionId == productionId).firstOrNull;

  List<ProductionPlan> get rescueProductions => productions.where((item) {
        final status = _statusFor(item.id);
        return storeClosed && status != null && status.remainingQuantity > 0;
      }).toList();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      children: [
        Row(children: [
          CircleAvatar(
            radius: 21,
            backgroundColor: Colors.white,
            backgroundImage: storeImage != null && storeImage!.isNotEmpty
                ? (storeImage!.startsWith('http') ? NetworkImage(storeImage!) : FileImage(File(storeImage!)))
                : null,
            child: storeImage == null || storeImage!.isEmpty ? const Icon(Icons.storefront_outlined, color: AppColors.pdfOrange, size: 24) : null,
          ),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Selamat Datang, $firstName', style: const TextStyle(fontWeight: FontWeight.w600)),
            Text(storeName.isEmpty ? 'Nama Toko' : storeName, style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12)),
          ])),
          _RoundIcon(icon: Icons.notifications_none_rounded, onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const _NotificationsPage()))),
        ]),
        const SizedBox(height: 24),
        _DashboardHeader(title: l10n.text('todays_overview'), action: null),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _OverviewCard(icon: Icons.bar_chart_rounded, value: summaryLoading ? '-' : '$producedToday pcs', label: l10n.text('produced'), color: const Color(0xFFE6F0FF))),
          const SizedBox(width: 8),
          Expanded(child: _OverviewCard(icon: Icons.shopping_cart_outlined, value: summaryLoading ? '-' : '$soldToday pcs', label: l10n.text('sold'), color: const Color(0xFFE4FAF1))),
          const SizedBox(width: 8),
          Expanded(child: _OverviewCard(icon: Icons.receipt_long_outlined, value: summaryLoading ? '-' : '$remainingToday pcs', label: l10n.text('remaining'), color: const Color(0xFFFFEEE8))),
        ]),
        const SizedBox(height: 12),
        _ProductionActionButton(label: 'Perbarui Status Penjualan', onPressed: _openSalesStatus),
        const SizedBox(height: 22),
        _DashboardHeader(title: l10n.text('food_rescue'), action: 'Lihat Semua', onTap: rescueProductions.isEmpty ? null : () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _HomepageAllRescuePage(productions: rescueProductions, statuses: statuses)))),
        const SizedBox(height: 10),
        if (rescueProductions.isEmpty)
          const Text('Belum ada produk tersisa setelah toko ditutup.', style: TextStyle(color: AppColors.pdfMuted))
        else
          SizedBox(
            height: 285,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: rescueProductions.take(4).length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (_, index) {
                final production = rescueProductions[index];
                return _RescueProductTile(production: production, status: _statusFor(production.id)!, onRescue: () => _message(context, 'Produk siap diselamatkan'));
              },
            ),
          ),
        const SizedBox(height: 22),
        _DashboardHeader(title: 'Riwayat Produksi', action: storeClosed ? 'Lihat Semua' : null, onTap: storeClosed ? () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _HomepageAllHistoryPage(productions: productions, statuses: statuses))) : null),
        const SizedBox(height: 10),
        if (storeClosed)
          ...productions.take(3).map((production) => Padding(padding: const EdgeInsets.only(bottom: 10), child: _ProductionHistoryTile(production: production, status: _statusFor(production.id))))
        else
          const SizedBox(height: 8),
      ],
    );
  }
}
