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
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: _TileImage(
            path: product.imagePath,
            fallback: const Center(
              child: Icon(
                Icons.bakery_dining_outlined,
                size: 88,
                color: AppColors.pdfOrange,
              ),
            ),
          ),
        ),
        Text(
          product.productName,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          maxLines: 2,
          softWrap: true,
          overflow: TextOverflow.ellipsis,
        ),
        Text(product.description, style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12, height: 1.25), maxLines: 2, overflow: TextOverflow.ellipsis),
        SizedBox(height: 7),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(child: Text(product.category, style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.right)),
            Align(alignment: Alignment.centerRight, child: Text('Rp ${_formatRupiah(product.initialPrice)}', style: const TextStyle(color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold))),
          ],
        ),
      ]),
    ),
  );
}

String _formatRupiah(int value) {
  return value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
}

class _TileImage extends StatelessWidget {
  const _TileImage({required this.path, required this.fallback});

  final String? path;
  final Widget fallback;

  @override
  Widget build(BuildContext context) {
    if (path == null || path!.trim().isEmpty) return fallback;
    final imagePath = path!;
    final image = imagePath.startsWith('http://') || imagePath.startsWith('https://')
        ? Image.network(imagePath, fit: BoxFit.cover, errorBuilder: (_, __, ___) => fallback)
        : Image.file(File(imagePath), fit: BoxFit.cover, errorBuilder: (_, __, ___) => fallback);
    return SizedBox(width: double.infinity, height: 130, child: image);
  }
}
class _ProductionActionButton extends StatelessWidget {
  const _ProductionActionButton({
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)
          ),
        ),
      ),
    );
  }
}
