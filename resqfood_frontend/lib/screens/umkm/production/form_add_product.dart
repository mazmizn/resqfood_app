part of '../../umkm_home_screen.dart';

class _AddProductPage extends StatefulWidget {
  const _AddProductPage({required this.api, required this.onCreated});
  final ProductionProductApi api;
  final Future<void> Function() onCreated;
  @override State<_AddProductPage> createState()=>_AddProductPageState();
}

class _AddProductPageState extends State<_AddProductPage> {
  final nameController=TextEditingController();
  final descriptionController=TextEditingController();
  final priceController=TextEditingController();
  String category='select_product_category';
  XFile? selectedImage;
  bool saving=false;
  @override void dispose(){nameController.dispose();descriptionController.dispose();priceController.dispose();super.dispose();}
  Future<void> _pickImage() async { if (saving) return; final picked=await ImagePicker().pickImage(source:ImageSource.gallery); if(mounted&&picked!=null)setState(()=>selectedImage=picked); }
  Future<void> _save() async {
    final l10n=context.l10n; final price=int.tryParse(priceController.text.replaceAll('.', '').replaceAll(',', '').trim());
    if(selectedImage==null||nameController.text.trim().isEmpty||descriptionController.text.trim().isEmpty||category==l10n.text('select_product_category')||price==null||price<0){_message(context,'Lengkapi data produk');return;}
    setState(()=>saving=true);
    try { await widget.api.create(ProductionProduct(id:'',productName:nameController.text.trim(),description:descriptionController.text.trim(),category:category,initialPrice:price,imagePath:selectedImage?.path)); await widget.onCreated(); if(mounted){_message(context,'Produk berhasil ditambahkan');Navigator.of(context).pop();} }
    catch(_){if(mounted)_message(context,'Gagal menambahkan produk');} finally {if(mounted)setState(()=>saving=false);}
  }
  @override Widget build(BuildContext context){final l10n=context.l10n;final price=int.tryParse(priceController.text.replaceAll('.', '').replaceAll(',', '').trim());final valid=selectedImage!=null&&nameController.text.trim().isNotEmpty&&descriptionController.text.trim().isNotEmpty&&category!=l10n.text('select_product_category')&&price!=null&&price>=0;return _ProductionFormPage(button:saving?'Memproses...':valid?l10n.text('add_product'):'Silakan Lengkapi Form',onSubmit:_save,enabled:!saving&&valid,children:[
    _PhotoPickerBox(selectedPath:selectedImage?.path,onTap:_pickImage,enabled:!saving),
    const SizedBox(height:16),
    _WorkflowInput(label:l10n.text('product_name'),hint:'Chocolate Croissant',controller:nameController,enabled:!saving,onChanged:(_)=>setState((){})),
    _WorkflowInput(label:l10n.text('description'),hint:'Describe your product ingredients, taste, and characteristics...',maxLines:3,controller:descriptionController,enabled:!saving,onChanged:(_)=>setState((){})),
    _WorkflowDropdown(label:l10n.text('category'),value:category== 'select_product_category'?l10n.text('select_product_category'):category,values:[l10n.text('select_product_category'),l10n.text('pastry'),l10n.text('cake'),l10n.text('bread')],onChanged:(value)=>setState(()=>category=value),enabled:!saving),
    _WorkflowInput(label:l10n.text('regular_price'),hint:'0',suffix:'Rp',controller:priceController,enabled:!saving,onChanged:(_)=>setState((){})),
  ]);}
}
