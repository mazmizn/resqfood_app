part of '../../umkm_home_screen.dart';

Widget _productImage(String? path, {double size = 112, IconData fallback = Icons.inventory_2_outlined}) {
  final hasImage = path != null && path.trim().isNotEmpty;
  final image = hasImage
      ? (path!.startsWith('http://') || path.startsWith('https://')
          ? Image.network(path, width: size, height: size, fit: BoxFit.cover)
          : Image.file(File(path), width: size, height: size, fit: BoxFit.cover))
      : null;
  return Container(
    width: size,
    height: size,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(color: const Color(0xFFFFEEE8), borderRadius: BorderRadius.circular(14)),
    child: image ?? Center(child: Icon(fallback, color: AppColors.pdfOrange, size: size * .42)),
  );
}

class _RescueProductTile extends StatelessWidget {
  const _RescueProductTile({required this.production, required this.status, this.onRescue});

  final ProductionPlan production;
  final DailySalesStatus status;
  final VoidCallback? onRescue;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 165,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _productImage(production.imagePath, size: 145),
          const SizedBox(height: 8),
          Text(production.productName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          Row(children: [const Icon(Icons.inventory_2_outlined, size: 14), const SizedBox(width: 4), Text('${status.remainingQuantity} pcs', style: const TextStyle(fontSize: 12))]),
          const SizedBox(height: 4),
          Row(children: [const Icon(Icons.access_time, size: 14), const SizedBox(width: 4), Text(production.productionTime, style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12))]),
          const SizedBox(height: 8),
          _PdfButton(label: 'Rescue', onPressed: onRescue, height: 34),
        ],
      ),
    );
  }
}

class _ProductionHistoryTile extends StatelessWidget {
  const _ProductionHistoryTile({required this.production, required this.status});

  final ProductionPlan production;
  final DailySalesStatus? status;

  @override
  Widget build(BuildContext context) {
    final sold = status?.soldQuantity ?? 0;
    final remaining = status?.remainingQuantity ?? production.quantity;
    final loss = remaining * production.initialPrice;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          _productImage(production.imagePath, size: 78),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(production.productName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Row(children: [const Icon(Icons.shopping_cart_outlined, size: 14), const SizedBox(width: 4), Text('$sold pcs')]),
              const SizedBox(height: 5),
              Row(children: [const Icon(Icons.access_time, size: 14), const SizedBox(width: 4), Text(production.productionDate, style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11))]),
            ]),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Row(children: [const Icon(Icons.inventory_2_outlined, size: 14), const SizedBox(width: 4), Text('$remaining pcs')]),
            const SizedBox(height: 22),
            Row(children: [const Icon(Icons.attach_money, size: 14), const SizedBox(width: 2), Text('Rp ${_formatRupiah(loss)}', style: const TextStyle(fontWeight: FontWeight.w600))]),
          ]),
        ],
      ),
    );
  }
}

String _formatRupiah(int value) {
  final digits = value.toString();
  final groups = <String>[];
  for (var end = digits.length; end > 0; end -= 3) {
    final start = end - 3 < 0 ? 0 : end - 3;
    groups.insert(0, digits.substring(start, end));
  }
  return groups.join('.');
}

class _HomepageAllHistoryPage extends StatelessWidget {
  const _HomepageAllHistoryPage({required this.productions, required this.statuses});

  final List<ProductionPlan> productions;
  final List<DailySalesStatus> statuses;

  @override
  Widget build(BuildContext context) {
    DailySalesStatus? statusFor(String id) => statuses.where((item) => item.productionId == id).firstOrNull;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(backgroundColor: AppColors.pdfBackground, title: const Text('Riwayat Produksi')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: productions.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (_, index) => _ProductionHistoryTile(production: productions[index], status: statusFor(productions[index].id)),
      ),
    );
  }
}

class _HomepageAllRescuePage extends StatelessWidget {
  const _HomepageAllRescuePage({required this.productions, required this.statuses});

  final List<ProductionPlan> productions;
  final List<DailySalesStatus> statuses;

  @override
  Widget build(BuildContext context) {
    DailySalesStatus? statusFor(String id) => statuses.where((item) => item.productionId == id).firstOrNull;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(backgroundColor: AppColors.pdfBackground, title: const Text('Penyelamatan Makanan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: productions.map((production) => _RescueProductTile(production: production, status: statusFor(production.id)!)).toList(),
          ),
        ],
      ),
    );
  }
}
