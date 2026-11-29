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
  Future<void> _pickImage() async { final picked=await ImagePicker().pickImage(source:ImageSource.gallery); if(mounted&&picked!=null)setState(()=>selectedImage=picked); }
  Future<void> _save() async {
    final l10n=context.l10n; final price=int.tryParse(priceController.text.replaceAll('.', '').replaceAll(',', '').trim());
    if(nameController.text.trim().isEmpty||descriptionController.text.trim().isEmpty||category==l10n.text('select_product_category')||price==null||price<0){_message(context,'Lengkapi data produk');return;}
    setState(()=>saving=true);
    try { await widget.api.create(ProductionProduct(id:'',productName:nameController.text.trim(),description:descriptionController.text.trim(),category:category,initialPrice:price,imagePath:selectedImage?.path)); await widget.onCreated(); if(mounted){_message(context,'Produk berhasil ditambahkan');Navigator.of(context).pop();} }
    catch(_){if(mounted)_message(context,'Gagal menambahkan produk');} finally {if(mounted)setState(()=>saving=false);}
  }
  @override Widget build(BuildContext context){final l10n=context.l10n;return _ProductionFormPage(button:saving?'Menyimpan...':l10n.text('add_product'),onSubmit:saving?(){}:_save,children:[
    Container(height:300,decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(14)),child:Center(child:FilledButton.icon(onPressed:_pickImage,icon:const Icon(Icons.file_upload_outlined,size:18),label:Text(selectedImage==null?l10n.text('upload_image'):selectedImage!.name),style:FilledButton.styleFrom(backgroundColor:AppColors.pdfText,shape:const StadiumBorder())))),
    const SizedBox(height:16),
    _WorkflowInput(label:l10n.text('product_name'),hint:'Chocolate Croissant',controller:nameController),
    _WorkflowInput(label:l10n.text('description'),hint:'Describe your product ingredients, taste, and characteristics...',maxLines:3,controller:descriptionController),
    _WorkflowDropdown(label:l10n.text('category'),value:category== 'select_product_category'?l10n.text('select_product_category'):category,values:[l10n.text('select_product_category'),l10n.text('pastry'),l10n.text('cake'),l10n.text('bread')],onChanged:(value)=>setState(()=>category=value)),
    _WorkflowInput(label:l10n.text('regular_price'),hint:'0',suffix:'Rp',controller:priceController),
  ]);}
}