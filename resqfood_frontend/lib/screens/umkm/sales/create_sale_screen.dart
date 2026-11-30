part of '../../umkm_home_screen.dart';

class _CreateSalePage extends StatefulWidget {
  const _CreateSalePage({required this.products, required this.api, required this.onCreated});

  final List<ProductionProduct> products;
  final SurplusSaleApi api;
  final Future<void> Function() onCreated;

  @override
  State<_CreateSalePage> createState() => _CreateSalePageState();
}

class _CreateSalePageState extends State<_CreateSalePage> {
  String? productId;
  final quantity = TextEditingController();
  final productionTime = TextEditingController();
  final pickupDeadline = TextEditingController();
  final salePrice = TextEditingController();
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

  Future<void> _save() async {
    final product = widget.products.where((p) => p.id == productId).firstOrNull;
    final price = int.tryParse(salePrice.text.replaceAll('.', '').replaceAll(',', '').trim());
    if (selectedImage == null || product == null || price == null || quantity.text.trim().isEmpty || productionTime.text.trim().isEmpty || pickupDeadline.text.trim().isEmpty) {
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
      await widget.api.create(SurplusSale(id: '', productId: product.id, productName: product.productName, surplusQuantity: int.parse(quantity.text.trim()), productionTime: productionTime.text.trim(), pickupDeadline: pickupDeadline.text.trim(), normalPrice: product.initialPrice, salePrice: price, imagePath: selectedImage?.path));
      await widget.onCreated();
      if (mounted) {
        _message(context, 'Penjualan berhasil dibuat');
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (mounted) _message(context, 'Gagal membuat penjualan');
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = widget.products.where((p) => p.id == productId).firstOrNull;
    if (selected != null) salePrice.text = (selected.initialPrice * .90).round().toString();
    final quantityValue = int.tryParse(quantity.text.trim());
    final formValid = selectedImage != null && selected != null && quantityValue != null && quantityValue > 0 && productionTime.text.trim().isNotEmpty && pickupDeadline.text.trim().isNotEmpty && salePrice.text.trim().isNotEmpty;

    return _ProductionFormPage(
      button: saving ? 'Memproses...' : formValid ? 'Buat Penjualan' : 'Silakan Lengkapi Form',
      onSubmit: _save,
      enabled: !saving && formValid,
      children: [
        _PhotoPickerBox(selectedPath: selectedImage?.path, onTap: _pickImage, enabled: !saving),
        const SizedBox(height: 16),
        _WorkflowDropdown(label: 'Nama Produk', value: selected?.productName ?? 'Pilih produk', values: ['Pilih produk', ...widget.products.map((p) => p.productName)], onChanged: saving ? (_) {} : (value) { final item = widget.products.where((p) => p.productName == value).firstOrNull; setState(() { productId = item?.id; if (item != null) salePrice.text = (item.initialPrice * .90).round().toString(); }); }, enabled: !saving),
        _WorkflowInput(label: 'Jumlah Produk Surplus', hint: '0', suffix: 'pcs', controller: quantity, enabled: !saving, onChanged: (_) => setState(() {})),
        _WorkflowInput(label: 'Waktu Produksi', hint: 'Pilih tanggal dan waktu', controller: productionTime, enabled: !saving, readOnly: true, onTap: () => _pickDateTime(context, productionTime, onPicked: () => setState(() {}))),
        _WorkflowInput(label: 'Batas Waktu Pengambilan', hint: 'Pilih tanggal dan waktu', controller: pickupDeadline, enabled: !saving, readOnly: true, onTap: () => _pickDateTime(context, pickupDeadline, onPicked: () => setState(() {}))),
        if (selected != null) Padding(padding: const EdgeInsets.only(bottom: 8), child: Text('Harga normal: Rp ${selected.initialPrice}. Harga jual otomatis diskon 10%.', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12))),
        _WorkflowInput(label: 'Harga Jual', hint: 'Harga setelah diskon 10%', suffix: 'Rp', controller: salePrice, enabled: false),
      ],
    );
  }
}
