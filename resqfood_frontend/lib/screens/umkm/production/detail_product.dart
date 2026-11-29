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
    return _ProductionFormPage(
      button: saving ? 'Menyimpan...' : 'Simpan Perubahan',
      onSubmit: saving ? () {} : _update,
      children: [
        _PdfLabel(l10n.text('product_image')),
        const SizedBox(height: 8),
        Container(
          height: 100,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
          child: Center(
            child: FilledButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.file_upload_outlined, size: 18),
              label: Text(selectedImage?.name ?? l10n.text('upload_image')),
              style: FilledButton.styleFrom(backgroundColor: AppColors.pdfText, shape: const StadiumBorder()),
            ),
          ),
        ),
        const SizedBox(height: 16),
        _WorkflowInput(label: l10n.text('product_name'), hint: 'Nama produk', controller: name),
        _WorkflowInput(label: l10n.text('description'), hint: 'Deskripsi produk', maxLines: 3, controller: description),
        _WorkflowDropdown(label: l10n.text('category'), value: category, values: [l10n.text('pastry'), l10n.text('cake'), l10n.text('bread')], onChanged: (value) => setState(() => category = value)),
        _WorkflowInput(label: l10n.text('regular_price'), hint: '0', suffix: 'Rp', controller: price),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(onPressed: saving ? null : _delete, icon: const Icon(Icons.delete_outline), label: const Text('Hapus Produk')),
        ),
      ],
    );
  }
}