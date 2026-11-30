part of '../../umkm_home_screen.dart';

class _SalesDashboard extends StatelessWidget {
  const _SalesDashboard({required this.sales, required this.products, required this.loading, required this.onChanged, required this.onCreate});

  final List<SurplusSale> sales;
  final List<ProductionProduct> products;
  final bool loading;
  final VoidCallback onChanged;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());
    if (sales.isEmpty) return _SalesBlankPage(onCreate: onCreate);

    return ListView(
      padding: const EdgeInsets.fromLTRB(15, 18, 15, 100),
      children: [
        _ProductionActionButton(icon: Icons.add, label: 'Buat Penjualan', onPressed: onCreate),
        const SizedBox(height: 22),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: sales.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: .78,
          ),
          itemBuilder: (_, index) => _SaleTile(sale: sales[index], products: products, onChanged: onChanged),
        ),
      ],
    );
  }
}

class _SaleTile extends StatelessWidget {
  const _SaleTile({required this.sale, required this.products, required this.onChanged});

  final SurplusSale sale;
  final List<ProductionProduct> products;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final product = products.where((item) => item.id == sale.productId).firstOrNull;
    final imagePath = sale.imagePath ?? product?.imagePath;
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _SaleDetailPage(sale: sale, products: products))).then((_) => onChanged()),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: _TileImage(
                  path: imagePath,
                  fallback: const Center(child: Icon(Icons.fastfood_outlined, size: 76, color: AppColors.pdfOrange)),
                ),
              ),
            ),
            Text(sale.productName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Text('${sale.surplusQuantity} pcs • ${sale.status}', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12)),
            const SizedBox(height: 4),
            Align(alignment: Alignment.centerRight, child: Text('Rp ${_formatRupiah(sale.salePrice)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
          ],
        ),
      ),
    );
  }
}
