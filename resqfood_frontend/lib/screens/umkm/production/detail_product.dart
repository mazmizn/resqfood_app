part of '../../umkm_home_screen.dart';

class _ProductDetailPage extends StatefulWidget {
  const _ProductDetailPage({required this.product});
  final ProductionProduct product;
  @override State<_ProductDetailPage> createState()=>_ProductDetailPageState();
}

class _ProductDetailPageState extends State<_ProductDetailPage> {
  final api=ProductionProductApi();
  late final name=TextEditingController(text:widget.product.productName);
  late final description=TextEditingController(text:widget.product.description);
  late final price=TextEditingController(text:widget.product.initialPrice.toString());
  late String category=widget.product.category;
  XFile? selectedImage;
  bool saving=false;
  @override void dispose(){name.dispose();description.dispose();price.dispose();super.dispose();}
  Future<void> _pickImage() async {final picked=await ImagePicker().pickImage(source:ImageSource.gallery);if(mounted&&picked!=null)setState(()=>selectedImage=picked);}
  Future<void> _update() async {final value=int.tryParse(price.text.replaceAll('.', '').replaceAll(',', '').trim());if(name.text.trim().isEmpty||description.text.trim().isEmpty||value==null||value<0){_message(context,'Lengkapi data produk');return;}setState(()=>saving=true);try{await api.update(ProductionProduct(id:widget.product.id,productName:name.text.trim(),description:description.text.trim(),category:category,initialPrice:value,imagePath:selectedImage?.path??widget.product.imagePath));if(mounted)Navigator.of(context).pop(true);}catch(_){if(mounted)_message(context,'Gagal memperbarui produk');}finally{if(mounted)setState(()=>saving=false);}}
  Future<void> _delete() async {final ok=await showDialog<bool>(context:context,builder:(_)=>AlertDialog(title:const Text('Hapus produk?'),content:const Text('Data produk ini akan dihapus.'),actions:[TextButton(onPressed:()=>Navigator.pop(context,false),child:const Text('Batal')),FilledButton(onPressed:()=>Navigator.pop(context,true),child:const Text('Hapus'))]))??false;if(!ok)return;try{await api.delete(widget.product.id);if(mounted)Navigator.of(context).pop(true);}catch(_){if(mounted)_message(context,'Gagal menghapus produk');}}
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final parsedPrice = int.tryParse(price.text.replaceAll('.', '').replaceAll(',', '').trim());
    final hasImage = selectedImage != null || (widget.product.imagePath?.trim().isNotEmpty ?? false);
    final formValid = hasImage && name.text.trim().isNotEmpty && description.text.trim().isNotEmpty && parsedPrice != null && parsedPrice >= 0;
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
        _PhotoPickerBox(height: 300, selectedPath: selectedImage?.path, existingPath: widget.product.imagePath, onTap: _pickImage, enabled: !saving),
        const SizedBox(height: 16),
        _WorkflowInput(label: l10n.text('product_name'), hint: 'Nama produk', controller: name, enabled: !saving, onChanged: (_) => setState(() {})),
        _WorkflowInput(label: l10n.text('description'), hint: 'Deskripsi produk', maxLines: 3, controller: description, enabled: !saving, onChanged: (_) => setState(() {})),
        _WorkflowDropdown(label: l10n.text('category'), value: category, values: [l10n.text('pastry'), l10n.text('cake'), l10n.text('bread')], onChanged: (value) => setState(() => category = value), enabled: !saving),
        _WorkflowInput(label: l10n.text('regular_price'), hint: '0', suffix: 'Rp', controller: price, enabled: !saving, onChanged: (_) => setState(() {})),
      ],
    );
  }
}
