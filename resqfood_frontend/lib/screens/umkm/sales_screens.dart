part of '../umkm_home_screen.dart';

class _SalesPage extends StatefulWidget {
  const _SalesPage();
  @override State<_SalesPage> createState() => _SalesPageState();
}

class _SalesPageState extends State<_SalesPage> {
  final saleApi = SurplusSaleApi();
  final productApi = ProductionProductApi();
  List<SurplusSale> sales = [];
  List<ProductionProduct> products = [];
  bool loading = true;
  @override void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    // Load products independently so a sales endpoint error does not empty
    // the product dropdown in the create-sales form.
    try {
      final loadedProducts = await productApi.index();
      if (mounted) setState(() => products = loadedProducts);
    } catch (_) {}
    try {
      final loadedSales = await saleApi.index();
      if (mounted) setState(() => sales = loadedSales);
    } catch (_) {}
    if (mounted) setState(() => loading = false);
  }
  @override Widget build(BuildContext context) => _SalesDashboard(sales: sales, products: products, loading: loading, onChanged: _load, onCreate: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _CreateSalePage(products: products, api: saleApi, onCreated: _load))));
}

class _SalesDashboard extends StatelessWidget {
  const _SalesDashboard({required this.sales, required this.products, required this.loading, required this.onChanged, required this.onCreate});
  final List<SurplusSale> sales;
  final List<ProductionProduct> products;
  final bool loading;
  final VoidCallback onChanged;
  final VoidCallback onCreate;
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(15, 18, 15, 100), children: [
    const Text('Penjualan Surplus', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
    const SizedBox(height: 18),
    _ProductionActionButton(icon: Icons.add, label: 'Buat Penjualan', onPressed: onCreate),
    const SizedBox(height: 22),
    if (loading) const Center(child: CircularProgressIndicator()) else if (sales.isEmpty) const Text('Belum ada penjualan surplus.'),
    if (sales.isNotEmpty) GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: sales.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: .78), itemBuilder: (_, index) => _SaleTile(sale: sales[index], products: products, onChanged: onChanged)),
  ]);
}

class _SaleTile extends StatelessWidget {
  const _SaleTile({required this.sale, required this.products, required this.onChanged});
  final SurplusSale sale;
  final List<ProductionProduct> products;
  final VoidCallback onChanged;
  @override Widget build(BuildContext context) => InkWell(borderRadius: BorderRadius.circular(22), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => _SaleDetailPage(sale: sale, products: products))).then((_) => onChanged()), child: Container(padding: const EdgeInsets.fromLTRB(12, 12, 12, 10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Expanded(child: Center(child: Icon(Icons.fastfood_outlined, size: 76, color: AppColors.pdfOrange))),
    Text(sale.productName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis),
    const SizedBox(height: 4), Text('${sale.surplusQuantity} pcs • ${sale.status}', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12)),
    const SizedBox(height: 4), Align(alignment: Alignment.centerRight, child: Text('Rp ${sale.salePrice}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
  ])));
}
class _CreateSalePage extends StatefulWidget {
  const _CreateSalePage({required this.products, required this.api, required this.onCreated});
  final List<ProductionProduct> products;
  final SurplusSaleApi api;
  final Future<void> Function() onCreated;
  @override State<_CreateSalePage> createState() => _CreateSalePageState();
}

class _CreateSalePageState extends State<_CreateSalePage> {
  String? productId;
  final quantity = TextEditingController();
  final productionTime = TextEditingController();
  final pickupDeadline = TextEditingController();
  final salePrice = TextEditingController();
  XFile? selectedImage;
  bool saving = false;
  @override void dispose() { quantity.dispose(); productionTime.dispose(); pickupDeadline.dispose(); salePrice.dispose(); super.dispose(); }
  Future<void> _pickImage() async { final picked = await ImagePicker().pickImage(source: ImageSource.gallery); if (mounted && picked != null) setState(() => selectedImage = picked); }
  Future<void> _save() async {
    final product = widget.products.where((p) => p.id == productId).firstOrNull;
    final price = int.tryParse(salePrice.text.replaceAll('.', '').replaceAll(',', '').trim());
    if (product == null || price == null || quantity.text.trim().isEmpty || productionTime.text.trim().isEmpty || pickupDeadline.text.trim().isEmpty) { _message(context, 'Lengkapi data penjualan'); return; }
    final min = (product.initialPrice * .85).ceil(); final max = (product.initialPrice * .90).floor();
    if (price < min || price > max) { _message(context, 'Harga jual harus diskon 10-15% dari harga normal'); return; }
    setState(() => saving = true);
    try { await widget.api.create(SurplusSale(id: '', productId: product.id, productName: product.productName, surplusQuantity: int.parse(quantity.text.trim()), productionTime: productionTime.text.trim(), pickupDeadline: pickupDeadline.text.trim(), normalPrice: product.initialPrice, salePrice: price, imagePath: selectedImage?.path)); await widget.onCreated(); if (mounted) { _message(context, 'Penjualan berhasil dibuat'); Navigator.of(context).pop(); } }
    catch (_) { if (mounted) _message(context, 'Gagal membuat penjualan'); }
    finally { if (mounted) setState(() => saving = false); }
  }
  @override Widget build(BuildContext context) {
    final l10n = context.l10n; 
    final selected = widget.products.where((p) => p.id == productId).firstOrNull; 

    return _ProductionFormPage(
      button: saving ? 'Menyimpan...' : 'Buat Penjualan', 
      onSubmit: saving ? () {} : _save, 
      children: [
        Container(
          height: 300, 
          decoration: BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.circular(10)
          ), 
          child: Center(
            child: FilledButton.icon(
              onPressed: _pickImage, 
              icon: Icon(
                Icons.file_upload_outlined, 
                size: 18
              ), 
              label: Text(
                selectedImage?.name ?? l10n.text('upload_image')
              ), 
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.pdfText, 
                shape: const StadiumBorder()
              )
            )
          )
        ),
    const SizedBox(height: 16),
    _WorkflowDropdown(label: 'Nama Produk', value: selected?.productName ?? 'Pilih produk', values: ['Pilih produk', ...widget.products.map((p) => p.productName)], onChanged: (value) { final item = widget.products.where((p) => p.productName == value).firstOrNull; setState(() => productId = item?.id); }),
    _WorkflowInput(label: 'Jumlah Produk Surplus', hint: '0', suffix: 'pcs', controller: quantity),
    _WorkflowInput(label: 'Waktu Produksi', hint: 'YYYY-MM-DD HH:MM', controller: productionTime),
    _WorkflowInput(label: 'Batas Waktu Pengambilan', hint: 'YYYY-MM-DD HH:MM', controller: pickupDeadline),
    if (selected != null) Padding(padding: const EdgeInsets.only(bottom: 8), child: Text('Harga normal: Rp ${selected.initialPrice}. Diskon wajib 10-15%.', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12))),
    _WorkflowInput(label: 'Harga Jual', hint: 'Harga setelah diskon', suffix: 'Rp', controller: salePrice),
  ]); }
}

class _SaleDetailPage extends StatefulWidget {
  const _SaleDetailPage({required this.sale, required this.products});
  final SurplusSale sale;
  final List<ProductionProduct> products;
  @override State<_SaleDetailPage> createState() => _SaleDetailPageState();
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
  @override void dispose() { quantity.dispose(); productionTime.dispose(); pickupDeadline.dispose(); salePrice.dispose(); super.dispose(); }
  Future<void> _pickImage() async { final picked = await ImagePicker().pickImage(source: ImageSource.gallery); if (mounted && picked != null) setState(() => selectedImage = picked); }
  Future<void> _update() async {
    final product = widget.products.where((p) => p.id == productId).firstOrNull; final price = int.tryParse(salePrice.text.replaceAll('.', '').replaceAll(',', '').trim());
    if (product == null || price == null || quantity.text.trim().isEmpty || productionTime.text.trim().isEmpty || pickupDeadline.text.trim().isEmpty) { _message(context, 'Lengkapi data penjualan'); return; }
    final min = (product.initialPrice * .85).ceil(); final max = (product.initialPrice * .90).floor();
    if (price < min || price > max) { _message(context, 'Harga jual harus diskon 10-15% dari harga normal'); return; }
    setState(() => saving = true);
    try { await api.update(SurplusSale(id: widget.sale.id, productId: product.id, productName: product.productName, surplusQuantity: int.parse(quantity.text.trim()), productionTime: productionTime.text.trim(), pickupDeadline: pickupDeadline.text.trim(), normalPrice: product.initialPrice, salePrice: price, imagePath: selectedImage?.path ?? widget.sale.imagePath, status: widget.sale.status)); if (mounted) Navigator.of(context).pop(true); }
    catch (error) { if (mounted) _message(context, 'Gagal memperbarui penjualan: $error'); }
    finally { if (mounted) setState(() => saving = false); }
  }
  Future<void> _delete() async { final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(title: const Text('Hapus penjualan?'), content: const Text('Informasi penjualan surplus ini akan dihapus.'), actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus'))])) ?? false; if (!ok) return; try { await api.delete(widget.sale.id); if (mounted) Navigator.of(context).pop(true); } catch (_) { if (mounted) _message(context, 'Gagal menghapus penjualan'); } }
  @override Widget build(BuildContext context) { final selected = widget.products.where((p) => p.id == productId).firstOrNull; return _ProductionFormPage(button: saving ? 'Menyimpan...' : 'Simpan Perubahan', onSubmit: saving ? () {} : _update, children: [
    _PdfLabel('Foto Produk'), const SizedBox(height: 8), Container(height: 120, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: Center(child: FilledButton.icon(onPressed: _pickImage, icon: const Icon(Icons.file_upload_outlined, size: 18), label: Text(selectedImage?.name ?? (widget.sale.imagePath == null ? 'Pilih foto' : 'Ganti foto')), style: FilledButton.styleFrom(backgroundColor: AppColors.pdfText, shape: const StadiumBorder())))),
    const SizedBox(height: 16),
    _WorkflowDropdown(label: 'Nama Produk', value: selected?.productName ?? widget.sale.productName, values: widget.products.map((p) => p.productName).toList(), onChanged: (value) { final item = widget.products.where((p) => p.productName == value).firstOrNull; if (item != null) setState(() => productId = item.id); }),
    _WorkflowInput(label: 'Jumlah Produk Surplus', hint: '0', suffix: 'pcs', controller: quantity),
    _WorkflowInput(label: 'Waktu Produksi', hint: 'YYYY-MM-DD HH:MM', controller: productionTime),
    _WorkflowInput(label: 'Batas Waktu Pengambilan', hint: 'YYYY-MM-DD HH:MM', controller: pickupDeadline),
    _WorkflowInput(label: 'Harga Jual', hint: 'Harga setelah diskon', suffix: 'Rp', controller: salePrice),
    const SizedBox(height: 8), SizedBox(width: double.infinity, child: OutlinedButton.icon(onPressed: saving ? null : _delete, icon: const Icon(Icons.delete_outline), label: const Text('Hapus Penjualan'))),
  ]); }
}