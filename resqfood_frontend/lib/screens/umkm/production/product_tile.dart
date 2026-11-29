part of '../../umkm_home_screen.dart';

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.product, this.onChanged});
  final ProductionProduct product;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(22),
    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _ProductDetailPage(product: product))).then((_) => onChanged?.call()),
    child: Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Expanded(child: Center(child: Icon(Icons.bakery_dining_outlined, size: 88, color: AppColors.pdfOrange))),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Text(product.productName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: 8),
            Flexible(child: Text(product.category, style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.right)),
          ],
        ),
        const SizedBox(height: 5),
        Text(product.description, style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12, height: 1.25), maxLines: 2, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 6),
        Align(alignment: Alignment.centerRight, child: Text('Rp ${product.initialPrice}', style: const TextStyle(color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold))),
      ]),
    ),
  );
}
class _ProductionActionButton extends StatelessWidget {
  const _ProductionActionButton({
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
      height: 48,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 18),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.pdfText,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
        ),
      ),
    );
  }
}
