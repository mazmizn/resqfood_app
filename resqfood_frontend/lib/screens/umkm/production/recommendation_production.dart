part of '../../umkm_home_screen.dart';

class _ProductionRecommendationCard extends StatefulWidget {
  const _ProductionRecommendationCard({
    required this.products,
    required this.productions,
    required this.onApply,
  });

  final List<ProductionProduct> products;
  final List<ProductionPlan> productions;
  final void Function(ProductionProduct product, int quantity) onApply;

  @override
  State<_ProductionRecommendationCard> createState() =>
      _ProductionRecommendationCardState();
}

class _ProductionRecommendationCardState
    extends State<_ProductionRecommendationCard> {
  int _selectedProductIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) return const SizedBox.shrink();
    final effectiveProducts = widget.products;

    if (_selectedProductIndex >= effectiveProducts.length) {
      _selectedProductIndex = 0;
    }
    final product = effectiveProducts[_selectedProductIndex];
    final recQty = ProductionRecommendationService.calculateRecommendation(
      product: product,
      history: widget.productions,
    );
    final reason = ProductionRecommendationService.getRecommendationReason(
      product: product,
      history: widget.productions,
    );
    final isMlReady = ProductionRecommendationService.isModelTrained(
      productId: product.id,
      history: widget.productions,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFBBF7D0), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Color(0xFF16A34A),
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rekomendasi Jumlah Produksi',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    Text(
                      isMlReady
                          ? 'Model Machine Learning (Aktif)'
                          : 'Model Forecasting (Cold-Start Heuristic)',
                      style: TextStyle(
                        fontSize: 11,
                        color: isMlReady ? const Color(0xFF16A34A) : AppColors.pdfMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (effectiveProducts.length > 1) ...[
            SizedBox(
              height: 34,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: effectiveProducts.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final isSelected = index == _selectedProductIndex;
                  return ChoiceChip(
                    label: Text(
                      effectiveProducts[index].productName,
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: const Color(0xFF16A34A),
                    backgroundColor: const Color(0xFFF3F4F6),
                    showCheckmark: false,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _selectedProductIndex = index);
                      }
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
          ],
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.productName,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reason,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.pdfMuted,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$recQty',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF16A34A),
                      ),
                    ),
                    const Text(
                      'pcs disarankan',
                      style: TextStyle(fontSize: 10, color: AppColors.pdfMuted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16A34A),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => widget.onApply(product, recQty),
              icon: const Icon(Icons.playlist_add_check, size: 18),
              label: Text('Terapkan Rekomendasi ($recQty pcs)'),
            ),
          ),
        ],
      ),
    );
  }
}