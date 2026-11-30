part of '../../umkm_home_screen.dart';

class _SalesPage extends StatefulWidget {
  const _SalesPage();

  @override
  State<_SalesPage> createState() => _SalesPageState();
}

class _SalesPageState extends State<_SalesPage> {
  final saleApi = SurplusSaleApi();
  final productApi = ProductionProductApi();
  List<SurplusSale> sales = [];
  List<ProductionProduct> products = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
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

  Future<void> _openCreateSale() async {
    try {
      final loadedProducts = await productApi.index();
      if (!mounted) return;
      setState(() => products = loadedProducts);
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => _CreateSalePage(products: loadedProducts, api: saleApi, onCreated: _load),
        ),
      );
    } catch (_) {
      if (mounted) _message(context, 'Gagal memuat daftar produk');
    }
  }

  @override
  Widget build(BuildContext context) => _SalesDashboard(
        sales: sales,
        products: products,
        loading: loading,
        onChanged: _load,
        onCreate: _openCreateSale,
      );
}
