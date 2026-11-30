part of '../../umkm_home_screen.dart';

class _StartProductionPage extends StatefulWidget {
  const _StartProductionPage({
    super.key,
    required this.products,
    required this.onSubmit,
    this.productions = const [],
    this.initialProductId,
    this.initialQuantity,
  });

  final List<ProductionProduct> products;
  final List<ProductionPlan> productions;
  final String? initialProductId;
  final int? initialQuantity;
  final Future<void> Function(String productId, int quantity, String date, String time) onSubmit;

  @override
  State<_StartProductionPage> createState() => _StartProductionPageState();
}

class _StartProductionPageState extends State<_StartProductionPage> {
  late String? productId = widget.initialProductId ??
      (widget.products.isNotEmpty ? widget.products.first.id : null);
  late final quantity = TextEditingController(
    text: widget.initialQuantity != null ? widget.initialQuantity.toString() : '',
  );
  late final date = TextEditingController(
    text: DateTime.now().toIso8601String().substring(0, 10),
  );
  late final time = TextEditingController(
    text:
        '${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}',
  );
  bool saving = false;

  @override
  void dispose() {
    quantity.dispose();
    date.dispose();
    time.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final value = int.tryParse(quantity.text.trim());
    if (productId == null || value == null || value < 1 || date.text.trim().isEmpty || time.text.trim().isEmpty) {
      _message(context, 'Lengkapi produk, jumlah, tanggal, dan waktu produksi');
      return;
    }
    setState(() => saving = true);
    try {
      await widget.onSubmit(productId!, value, date.text.trim(), time.text.trim());
      if (mounted) {
        _message(context, 'Produksi berhasil dimulai');
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (mounted) _message(context, 'Gagal menyimpan produksi');
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final effectiveProducts = widget.products;
    final parsedQuantity = int.tryParse(quantity.text.trim());
    final formValid = productId != null && parsedQuantity != null && parsedQuantity > 0 && date.text.trim().isNotEmpty && time.text.trim().isNotEmpty;

    final selectedProduct = effectiveProducts.where((p) => p.id == productId).firstOrNull ??
        effectiveProducts.firstOrNull;
    final selectedName = selectedProduct?.productName;
    if (productId == null && selectedProduct != null) {
      productId = selectedProduct.id;
    }

    int? recQty;
    String? recReason;
    if (selectedProduct != null) {
      recQty = ProductionRecommendationService.calculateRecommendation(
        product: selectedProduct,
        history: widget.productions,
      );
      recReason = ProductionRecommendationService.getRecommendationReason(
        product: selectedProduct,
        history: widget.productions,
      );
    }

    return _ProductionFormPage(
      button: saving ? 'Memproses...' : formValid ? l10n.text('start_production') : 'Silakan Lengkapi Form',
      onSubmit: _save,
      enabled: !saving && formValid,
      children: [
        _WorkflowDropdown(
          label: l10n.text('product_to_produce'),
          value: selectedName ?? l10n.text('select_product'),
          values: [l10n.text('select_product'), ...effectiveProducts.map((p) => p.productName)],
          onChanged: saving ? (_) {} : (value) {
            final selected = effectiveProducts.where((p) => p.productName == value).firstOrNull;
            setState(() => productId = selected?.id);
          },
        ),
        if (selectedProduct != null && recQty != null && recReason != null) ...[
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              border: Border.all(color: const Color(0xFF86EFAC)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.auto_awesome, color: Color(0xFF16A34A), size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Rekomendasi Produksi: $recQty pcs',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF15803D),
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  recReason,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF166534),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF15803D),
                      side: const BorderSide(color: Color(0xFF16A34A)),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: saving ? null : () {
                      setState(() {
                        quantity.text = recQty.toString();
                      });
                    },
                    icon: const Icon(Icons.check, size: 16),
                    label: Text('Gunakan Rekomendasi ($recQty pcs)'),
                  ),
                ),
              ],
            ),
          ),
        ],
        _WorkflowInput(label: l10n.text('production_quantity'), hint: '0', suffix: 'pcs', controller: quantity, enabled: !saving, onChanged: (_) => setState(() {})),
        _WorkflowInput(label: l10n.text('production_date'), hint: 'YYYY-MM-DD', controller: date, enabled: !saving, readOnly: true, onTap: () => _pickDate(context, date, onPicked: () => setState(() {}))),
        _WorkflowInput(label: l10n.text('production_time'), hint: 'HH:MM', controller: time, enabled: !saving, readOnly: true, onTap: () => _pickTime(context, time, onPicked: () => setState(() {}))),
      ],
    );
  }
}
