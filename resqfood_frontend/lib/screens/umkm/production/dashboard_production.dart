part of '../../umkm_home_screen.dart';

class _ProductionDashboard extends StatelessWidget {
  const _ProductionDashboard(
    {
      required this.onStartProduction, 
      required this.onViewAll, 
      required this.onProductionChanged, 
      required this.onProductChanged, 
      required this.products, 
      required this.productions, 
      required this.loading,
      this.onStartWithRecommendation,
    }
  );

  final VoidCallback onStartProduction;
  final VoidCallback onViewAll;
  final VoidCallback onProductionChanged;
  final VoidCallback onProductChanged;
  final List<ProductionProduct> products;
  final List<ProductionPlan> productions;
  final bool loading;
  final void Function(ProductionProduct product, int quantity)? onStartWithRecommendation;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ListView(
      padding: const EdgeInsets.fromLTRB(15, 18, 15, 100),
      children: [
        Text(
          l10n.text('monitor_production'), 
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24, 
            fontWeight: FontWeight.w500
          )
        ),
        const SizedBox(height: 18),
        _ProductionActionButton(
          icon: Icons.add, 
          label: l10n.text('start_new_production'), 
          onPressed: onStartProduction
        ),
        const SizedBox(height: 18),
        _ProductionRecommendationCard(
          products: products,
          productions: productions,
          onApply: (product, qty) {
            if (onStartWithRecommendation != null) {
              onStartWithRecommendation!(product, qty);
            } else {
              onStartProduction();
            }
          },
        ),
        const SizedBox(height: 22),
        if (loading) const Center(child: CircularProgressIndicator())
        else if (productions.isEmpty) SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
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
          Text(
            l10n.text('product'), 
            style: const TextStyle(
              fontSize: 20, 
              fontWeight: FontWeight.w500
            )
          ),
          const Spacer(),
          TextButton(
            onPressed: onViewAll, 
            child: Text(
              l10n.text('add_new_product'), 
              style: const TextStyle(
                color: AppColors.pdfMuted
              )
            )
          ),
        ]),
        const SizedBox(height: 4),
        if (products.isNotEmpty) GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            crossAxisSpacing: 10, 
            mainAxisSpacing: 10, 
            childAspectRatio: .86
          ),
          itemBuilder: (_, index) => _ProductTile(product: products[index], onChanged: onProductChanged),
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
        ),
      ],
    );
  }
}
