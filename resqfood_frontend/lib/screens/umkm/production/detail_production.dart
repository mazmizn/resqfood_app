part of '../../umkm_home_screen.dart';

class _ProductionDetailPage extends StatefulWidget {
  const _ProductionDetailPage({required this.production, required this.products});
  final ProductionPlan production;
  final List<ProductionProduct> products;
  @override State<_ProductionDetailPage> createState() => _ProductionDetailPageState();
}

class _ProductionDetailPageState extends State<_ProductionDetailPage> {
  final api = ProductionApi();
  late String productId = widget.production.productId;
  late final quantity = TextEditingController(text: widget.production.quantity.toString());
  late final date = TextEditingController(text: widget.production.productionDate);
  late final time = TextEditingController(text: widget.production.productionTime);
  List<ProductionProduct> get products => widget.products;
  bool saving = false;

  @override
  void dispose() { quantity.dispose(); date.dispose(); time.dispose(); super.dispose(); }

  Future<void> _update() async {
    final value = int.tryParse(quantity.text.trim());
    if (value == null || value < 1 || date.text.trim().isEmpty || time.text.trim().isEmpty) {
      _message(context, 'Lengkapi data produksi');
      return;
    }
    setState(() => saving = true);
    try {
      await api.update(ProductionPlan(id: widget.production.id, productId: productId, productName: products.where((p) => p.id == productId).map((p) => p.productName).firstOrNull ?? widget.production.productName, quantity: value, productionDate: date.text.trim(), productionTime: time.text.trim()));
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) { if (mounted) _message(context, 'Gagal memperbarui produksi'); }
    finally { if (mounted) setState(() => saving = false); }
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(title: const Text('Hapus produksi?'), content: const Text('Rencana produksi ini akan dihapus.'), actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus'))])) ?? false;
    if (!ok) return;
    try { await api.delete(widget.production.id); if (mounted) Navigator.of(context).pop(true); }
    catch (_) { if (mounted) _message(context, 'Gagal menghapus produksi'); }
  }

  @override
  Widget build(BuildContext context) {
    final parsedQuantity = int.tryParse(quantity.text.trim());
    final formValid = productId.isNotEmpty && parsedQuantity != null && parsedQuantity > 0 && date.text.trim().isNotEmpty && time.text.trim().isNotEmpty;
    return _ProductionFormPage(
    button: saving ? 'Memproses...' : formValid ? 'Simpan Perubahan' : 'Silakan Lengkapi Form',
    onSubmit: _update,
    enabled: !saving && formValid,
    headerAction: Container(
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(8),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        visualDensity: const VisualDensity(horizontal: -3, vertical: -3),
        onPressed: saving ? null : _delete,
        icon: const Icon(Icons.delete_outline, color: Colors.white, size: 20),
      ),
    ),
    children: [
      _WorkflowDropdown(label: context.l10n.text('product_to_produce'), value: products.where((p) => p.id == productId).map((p) => p.productName).firstOrNull ?? widget.production.productName, values: products.map((p) => p.productName).toList(), onChanged: saving ? (_) {} : (value) { final selected = products.where((p) => p.productName == value).firstOrNull; if (selected != null) setState(() => productId = selected.id); }, enabled: !saving),
      if (products.where((p) => p.id == productId).isNotEmpty) ...[
        Builder(builder: (context) {
          final prod = products.firstWhere((p) => p.id == productId);
          final rec = ProductionRecommendationService.calculateRecommendation(
            product: prod,
            history: const [],
          );
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: Color(0xFF16A34A), size: 16),
                const SizedBox(width: 6),
                Text(
                  'Estimasi rekomendasi produk ini: $rec pcs',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF15803D),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
      _WorkflowInput(label: context.l10n.text('production_quantity'), hint: '0', suffix: 'pcs', controller: quantity, enabled: !saving, onChanged: (_) => setState(() {})),
      _WorkflowInput(label: context.l10n.text('production_date'), hint: 'YYYY-MM-DD', controller: date, enabled: !saving, readOnly: true, onTap: () => _pickDate(context, date, onPicked: () => setState(() {}))),
      _WorkflowInput(label: context.l10n.text('production_time'), hint: 'HH:MM', controller: time, enabled: !saving, readOnly: true, onTap: () => _pickTime(context, time, onPicked: () => setState(() {}))),
    ],
  );
  }
}
