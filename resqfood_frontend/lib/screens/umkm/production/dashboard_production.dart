part of '../../umkm_home_screen.dart';

class _ProductionDashboard extends StatelessWidget {
  const _ProductionDashboard(
    {
      required this.onStartProduction,
      required this.onViewAll,
      required this.onAddProduct,
      required this.onProductionChanged, 
      required this.onProductChanged, 
      required this.products, 
      required this.productions, 
      required this.loading,
      this.onStartWithRecommendation,
      this.storeClosed = false,
    }
  );

  final VoidCallback? onStartProduction;
  final VoidCallback onViewAll;
  final VoidCallback onAddProduct;
  final VoidCallback onProductionChanged;
  final VoidCallback onProductChanged;
  final List<ProductionProduct> products;
  final List<ProductionPlan> productions;
  final bool loading;
  final void Function(ProductionProduct product, int quantity)? onStartWithRecommendation;
  final bool storeClosed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (!loading && products.isEmpty && productions.isEmpty) {
      return _ProductionBlankPage(onCreate: onAddProduct);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(15, 18, 15, 50),
      children: [
        _ProductionActionButton(
          icon: Icons.add, 
          label: storeClosed ? 'Toko Tutup' : l10n.text('start_new_production'),
          onPressed: onStartProduction
        ),
        const SizedBox(height: 18),
        if (loading) const Center(child: CircularProgressIndicator())
        else if (productions.isEmpty) SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              SizedBox(height: 10),
              Icon(
                Icons.no_food,
                color: Colors.black.withValues(alpha: 0.1),
                size: 50
              ),
              Text(
                'Belum ada produksi',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black.withValues(alpha: 0.2)
                )
              )
            ]
          ),
        ),
        if (productions.isNotEmpty) SizedBox(
          height: 368,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: productions.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (_, index) => _ProductionStatusCard(production: productions[index], products: products, onChanged: onProductionChanged),
          ),
        ),
        const SizedBox(height: 20),
        Row(children: [
          Row(
            spacing: 7,
            children: [
              ElevatedButton.icon(
                onPressed: onAddProduct,
                label: Icon(Icons.add),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity(
                    horizontal: -4
                  ),
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                )
              ),
              Text(
                l10n.text('product'), 
                style: const TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.w500
                )
              ),
            ],
          ),
          const Spacer(),
          TextButton(
            onPressed: onViewAll,
            child: Text(
              'Lihat Semua Produk',
              style: const TextStyle(
                color: AppColors.pdfMuted
              )
            )
          ),
        ]),
        const SizedBox(height: 10),
        if (products.isNotEmpty) LayoutBuilder(
          builder: (context, constraints) {
            final tileWidth = (constraints.maxWidth - 10) / 2;
            return Wrap(
              spacing: 10,
              runSpacing: 10,
              children: products.take(4).map((product) => SizedBox(
                width: tileWidth,
                child: _ProductTile(product: product, onChanged: onProductChanged),
              )).toList(),
            );
          },
        ) else if(products.isEmpty) SizedBox(
          width: double.infinity,
          height: 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              Stack(
                children: [
                  Icon(
                    Icons.inventory,
                    color: Colors.black.withValues(alpha: 0.1),
                    size: 50
                  ),
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _SlashPainter()
                    )
                  )
                ]
              ),
              Text(
                'Belum ada produk',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black.withValues(alpha: 0.2)
                )
              )
            ]
          ),
        )
      ],
    );
  }
}

class _ProductListPage extends StatelessWidget {
  const _ProductListPage({required this.products, required this.onChanged});

  final List<ProductionProduct> products;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(15, 8, 15, 32),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                spacing: 10,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      alignment: Alignment.center,
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity(
                        horizontal: -3,
                        vertical: -3
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 20
                        ),
                      ),
                    ),
                    Text(
                      'Kembali',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                      )
                    )
                  ],
                ),
              ),
            SizedBox(height: 20),
            if (products.isEmpty)
              const Center(child: Text('Belum ada produk'))
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  final tileWidth = (constraints.maxWidth - 10) / 2;
                  return Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: products
                        .map((product) => SizedBox(
                              width: tileWidth,
                              child: _ProductTile(product: product, onChanged: onChanged),
                            ))
                        .toList(),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
