part of '../../umkm_home_screen.dart';

class _ProductionStatusCard extends StatelessWidget {
  const _ProductionStatusCard(
    {
      required this.production, 
      required this.products, 
      required this.onChanged
    }
  );

  final ProductionPlan production;
  final List<ProductionProduct> products;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final product = products.where((item) => item.id == production.productId).firstOrNull;
    return InkWell(
    borderRadius: BorderRadius.circular(24),
    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _ProductionDetailPage(production: production, products: products))).then((_) => onChanged()),
    child: Container(
      width: 260,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(10)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          Text(
            production.productName, 
            style: const TextStyle(
              fontSize: 18, 
              fontWeight: FontWeight.w500
            ), 
            maxLines: 1, 
            overflow: TextOverflow.ellipsis
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: _TileImage(
                path: product?.imagePath,
                fallback: const Center(child: Icon(Icons.bakery_dining_outlined, size: 130, color: AppColors.pdfOrange)),
              ),
            )
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '${production.productionDate}  ${production.productionTime}', 
                style: const TextStyle(
                  fontSize: 12
                )
              ),
              Text(
                '${production.quantity} pcs', 
                style: const TextStyle(
                  color: AppColors.pdfMuted
                )
              ),
            ],
          ),
        ]
      ),
    ),
    );
  }
}
