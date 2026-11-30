part of '../../umkm_home_screen.dart';

class _RescueDashboard extends StatelessWidget {
  const _RescueDashboard({required this.onStartRescue});

  final VoidCallback onStartRescue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(15, 18, 15, 100),
      children: [
        Text(
          l10n.text('rescue_subtitle'),
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Text(
              l10n.text('rescue_overview'),
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => _message(context, 'Rescue details'),
              child: Text(
                l10n.text('view_detail'),
                style: TextStyle(color: AppColors.pdfMuted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: _RescueSummaryCard(
                icon: Icons.explore_outlined,
                value: '50',
                label: l10n.text('surplus_total'),
                color: AppColors.info,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _RescueSummaryCard(
                icon: Icons.favorite_border,
                value: '45',
                label: l10n.text('donation'),
                color: AppColors.success,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _RescueSummaryCard(
                icon: Icons.delete_outline,
                value: '5',
                label: l10n.text('waste'),
                color: AppColors.pdfOrange,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Text(
              l10n.text('food_rescue'),
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            TextButton(
              onPressed: onStartRescue,
              child: Text(
                l10n.text('view_all'),
                style: TextStyle(color: AppColors.pdfMuted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 274,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 2,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, index) => _RescueProductCard(
              title: index == 0 ? 'Choco Croissant' : 'Raspberry Danish',
              quantity: index == 0 ? '5 pcs' : '2 pcs',
              icon: index == 0
                  ? Icons.bakery_dining_outlined
                  : Icons.cake_outlined,
              onRescue: onStartRescue,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Text(
              l10n.text('food_rescue'),
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => _message(context, 'Semua riwayat rescue'),
              child: Text(
                l10n.text('view_all'),
                style: TextStyle(color: AppColors.pdfMuted),
              ),
            ),
          ],
        ),
        const Row(
          children: [
            Expanded(child: _RescueFilter(label: 'Semua Status')),
            SizedBox(width: 8),
            Expanded(child: _RescueFilter(label: 'Semua Jenis Transaksi')),
          ],
        ),
        const SizedBox(height: 12),
        const _RescueHistoryCard(),
      ],
    );
  }
}

