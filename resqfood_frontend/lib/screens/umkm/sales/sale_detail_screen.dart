part of '../../umkm_home_screen.dart';

class _SaleDetailPage extends StatefulWidget {
  const _SaleDetailPage({required this.sale, required this.products});

  final SurplusSale sale;
  final List<ProductionProduct> products;

  @override
  State<_SaleDetailPage> createState() => _SaleDetailPageState();
}

class _SaleDetailPageState extends State<_SaleDetailPage> {
  final api = SurplusSaleApi();
  late String productId = widget.sale.productId;
  late final quantity = TextEditingController(text: widget.sale.surplusQuantity.toString());
  late final productionTime = TextEditingController(text: widget.sale.productionTime);
  late final pickupDeadline = TextEditingController(text: widget.sale.pickupDeadline);
  late final salePrice = TextEditingController(text: widget.sale.salePrice.toString());
  XFile? selectedImage;
  bool saving = false;

  @override
  void dispose() {
    quantity.dispose();
    productionTime.dispose();
    pickupDeadline.dispose();
    salePrice.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (mounted && picked != null) setState(() => selectedImage = picked);
  }

  Future<void> _update() async {
    final product = widget.products.where((p) => p.id == productId).firstOrNull;
    final price = int.tryParse(salePrice.text.replaceAll('.', '').replaceAll(',', '').trim());
    if (product == null || price == null || quantity.text.trim().isEmpty || productionTime.text.trim().isEmpty || pickupDeadline.text.trim().isEmpty) {
      _message(context, 'Lengkapi data penjualan');
      return;
    }
    final expectedPrice = (product.initialPrice * .90).round();
    if (price != expectedPrice) {
      _message(context, 'Harga jual harus diskon tepat 10% dari harga normal');
      return;
    }
    setState(() => saving = true);
    try {
      await api.update(SurplusSale(id: widget.sale.id, productId: product.id, productName: product.productName, surplusQuantity: int.parse(quantity.text.trim()), productionTime: productionTime.text.trim(), pickupDeadline: pickupDeadline.text.trim(), normalPrice: product.initialPrice, salePrice: price, imagePath: selectedImage?.path ?? widget.sale.imagePath, status: widget.sale.status));
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (mounted) _message(context, 'Gagal memperbarui penjualan: $error');
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(title: const Text('Hapus penjualan?'), content: const Text('Informasi penjualan surplus ini akan dihapus.'), actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus'))])) ?? false;
    if (!ok) return;
    try {
      await api.delete(widget.sale.id);
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) _message(context, 'Gagal menghapus penjualan');
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = widget.products.where((p) => p.id == productId).firstOrNull;
    if (selected != null) salePrice.text = (selected.initialPrice * .90).round().toString();
    final quantityValue = int.tryParse(quantity.text.trim());
    final hasImage = selectedImage != null || (widget.sale.imagePath?.trim().isNotEmpty ?? false);
    final formValid = hasImage && selected != null && quantityValue != null && quantityValue > 0 && productionTime.text.trim().isNotEmpty && pickupDeadline.text.trim().isNotEmpty && salePrice.text.trim().isNotEmpty;

    return _ProductionFormPage(
      button: saving ? 'Memproses...' : formValid ? 'Simpan Perubahan' : 'Silakan Lengkapi Form',
      onSubmit: _update,
      enabled: !saving && formValid,
      headerAction: Container(decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)), child: IconButton(padding: EdgeInsets.zero, visualDensity: const VisualDensity(horizontal: -3, vertical: -3), onPressed: saving ? null : _delete, icon: const Icon(Icons.delete_outline, color: Colors.white, size: 20))),
      children: [
        const SizedBox(height: 8),
        _PhotoPickerBox(height: 300, selectedPath: selectedImage?.path, existingPath: widget.sale.imagePath, onTap: _pickImage, enabled: !saving),
        const SizedBox(height: 16),
        _WorkflowDropdown(label: 'Nama Produk', value: selected?.productName ?? widget.sale.productName, values: widget.products.map((p) => p.productName).toList(), onChanged: saving ? (_) {} : (value) { final item = widget.products.where((p) => p.productName == value).firstOrNull; if (item != null) setState(() { productId = item.id; salePrice.text = (item.initialPrice * .90).round().toString(); }); }, enabled: !saving),
        _WorkflowInput(label: 'Jumlah Produk Surplus', hint: '0', suffix: 'pcs', controller: quantity, enabled: !saving, onChanged: (_) => setState(() {})),
        _WorkflowInput(label: 'Waktu Produksi', hint: 'Pilih tanggal dan waktu', controller: productionTime, enabled: !saving, readOnly: true, onTap: () => _pickDateTime(context, productionTime, onPicked: () => setState(() {}))),
        _WorkflowInput(label: 'Batas Waktu Pengambilan', hint: 'Pilih tanggal dan waktu', controller: pickupDeadline, enabled: !saving, readOnly: true, onTap: () => _pickDateTime(context, pickupDeadline, onPicked: () => setState(() {}))),
        _WorkflowInput(label: 'Harga Jual', hint: 'Harga setelah diskon 10%', suffix: 'Rp', controller: salePrice, enabled: false),
      ],
    );
  }
}
