part of '../../umkm_home_screen.dart';

class _ProductionPage extends StatefulWidget {
  const _ProductionPage();

  @override
  State<_ProductionPage> createState() => _ProductionPageState();
}

class _ProductionPageState extends State<_ProductionPage> {
  final productApi = ProductionProductApi();
  final productionApi = ProductionApi();
  List<ProductionProduct> products = [];
  List<ProductionPlan> productions = [];
  bool loadingProducts = true;
  bool loadingProductions = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _loadProductions();
  }

  Future<void> _loadProducts() async {
    try {
      final loaded = await productApi.index();
      if (mounted) {
        setState(() {
          products = loaded;
          loadingProducts = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          products = [];
          loadingProducts = false;
        });
      }
    }
  }

  Future<void> _loadProductions() async {
    try {
      final loaded = await productionApi.index();
      if (mounted) {
        setState(() {
          productions = loaded;
          loadingProductions = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          productions = [];
          loadingProductions = false;
        });
      }
    }
  }

  Future<void> _createProduction(String productId, int quantity, String date, String time) async {
    if (products.isEmpty) {
      if (mounted) _message(context, 'Tambahkan produk terlebih dahulu.');
      return;
    }
    final product = products.firstWhere(
      (item) => item.id == productId,
    );
    try {
      final created = await productionApi.create(ProductionPlan(
        id: '',
        productId: productId,
        productName: product.productName,
        quantity: quantity,
        productionDate: date,
        productionTime: time,
      ));
      if (mounted) setState(() => productions = [created, ...productions]);
    } catch (_) {
      if (mounted) _message(context, 'Gagal menyimpan produksi.');
    }
  }

  @override
  Widget build(BuildContext context) => _ProductionDashboard(
    products: products,
    productions: productions,
    loading: loadingProducts || loadingProductions,
    onProductionChanged: _loadProductions,
    onProductChanged: _loadProducts,
    onStartProduction: () => Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _StartProductionPage(
        products: products,
        productions: productions,
        onSubmit: _createProduction,
      ),
    )).then((_) => _loadProductions()),
    onStartWithRecommendation: (product, qty) => Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _StartProductionPage(
        products: products,
        productions: productions,
        initialProductId: product.id,
        initialQuantity: qty,
        onSubmit: _createProduction,
      ),
    )).then((_) => _loadProductions()),
    onViewAll: () => Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _ProductListPage(products: products, onChanged: _loadProducts),
    )),
    onAddProduct: () => Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => _AddProductPage(api: productApi, onCreated: _loadProducts),
    )),
  );
}
