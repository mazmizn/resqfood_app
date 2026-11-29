part of '../umkm_home_screen.dart';

class _RescuePage extends StatefulWidget {
  const _RescuePage();

  @override
  State<_RescuePage> createState() => _RescuePageState();
}

class _RescuePageState extends State<_RescuePage> {
  @override
  Widget build(BuildContext context) => _RescueDashboard(
    onStartRescue: () =>
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const _StartRescuePage())),
  );
}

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

class _RescueSummaryCard extends StatelessWidget {
  const _RescueSummaryCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 126,
      padding: const EdgeInsets.fromLTRB(12, 12, 8, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const Spacer(),
          Text(label, style: const TextStyle(color: AppColors.pdfMuted)),
          const SizedBox(height: 2),
          Text('$value pcs', style: const TextStyle(fontSize: 17)),
        ],
      ),
    );
  }
}

class _RescueProductCard extends StatelessWidget {
  const _RescueProductCard({
    required this.title,
    required this.quantity,
    required this.icon,
    required this.onRescue,
  });

  final String title;
  final String quantity;
  final IconData icon;
  final VoidCallback onRescue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      width: 177,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Icon(icon, size: 105, color: AppColors.pdfOrange),
            ),
          ),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                quantity,
                style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
              const Spacer(),
              Text(
                '${l10n.text('made_at')} 9:00',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            width: double.infinity,
            child: FilledButton(
              onPressed: onRescue,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.pdfText,
                shape: const StadiumBorder(),
              ),
              child: Text(l10n.text('rescue')),
            ),
          ),
        ],
      ),
    );
  }
}

class _RescueFilter extends StatelessWidget {
  const _RescueFilter({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, size: 18),
        ],
      ),
    );
  }
}

class _RescueHistoryCard extends StatelessWidget {
  const _RescueHistoryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 18),
              SizedBox(width: 8),
              Text(
                'Sep 14, 2026 10:00 am',
                style: TextStyle(color: AppColors.pdfMuted),
              ),
              Spacer(),
              _RescueStatusBadge(),
            ],
          ),
          SizedBox(height: 18),
          Text(
            'Yayasan Harapan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 4),
          Text(
            '10 pcs rescued',
            style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _RescueStatusBadge extends StatelessWidget {
  const _RescueStatusBadge();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFE6FFF3),
      borderRadius: BorderRadius.circular(18),
    ),
    child: const Text(
      'Completed',
      style: TextStyle(color: AppColors.success, fontSize: 12),
    ),
  );
}

class _StartRescuePage extends StatefulWidget {
  const _StartRescuePage();

  @override
  State<_StartRescuePage> createState() => _StartRescuePageState();
}

class _StartRescuePageState extends State<_StartRescuePage> {
  String product = 'Choco Croissant';
  String pickup = 'select_pickup_method';
  final quantity = TextEditingController(text: '5');
  final notes = TextEditingController();

  @override
  void dispose() {
    quantity.dispose();
    notes.dispose();
    super.dispose();
  }

  void _findCommunity() {
    if (pickup == context.l10n.text('select_pickup_method')) {
      _message(context, 'Pilih pickup method terlebih dahulu');
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const _SearchingCommunitiesPage()),
    );
  }

  @override
  Widget build(BuildContext context) => _ProductionFormPage(
    button: context.l10n.text('find_community'),
    onSubmit: _findCommunity,
    children: [
      _WorkflowDropdown(
        label: context.l10n.text('product_name'),
        value: product,
        values: const ['Choco Croissant', 'Raspberry Danish'],
        onChanged: (value) => setState(() => product = value),
      ),
      _WorkflowInput(
        label: context.l10n.text('production_quantity'),
        hint: '5',
        suffix: 'pcs',
        controller: quantity,
      ),
      _WorkflowDropdown(
        label: context.l10n.text('pickup_method'),
        value: pickup == 'select_pickup_method'
            ? context.l10n.text('select_pickup_method')
            : pickup,
        values: [
          context.l10n.text('select_pickup_method'),
          context.l10n.text('self_pickup'),
          context.l10n.text('community_pickup'),
        ],
        onChanged: (value) => setState(() => pickup = value),
      ),
      _WorkflowInput(
        label: context.l10n.text('pickup_deadline'),
        hint: '10:00 am',
        icon: Icons.schedule_outlined,
      ),
      _WorkflowInput(
        label: context.l10n.text('notes_optional'),
        hint: context.l10n.text('add_notes'),
        maxLines: 3,
        controller: notes,
      ),
    ],
  );
}

class _SearchingCommunitiesPage extends StatelessWidget {
  const _SearchingCommunitiesPage();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
              ),
            ),
            const Spacer(),
            Image.asset('assets/images/logo2.png', height: 220),
            const SizedBox(height: 34),
            Text(
              l10n.text('searching_communities'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                l10n.text('communities_description'),
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                children: [
                  _ProductionActionButton(
                    label: l10n.text('keep_waiting'),
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const _CommunityFoundPage(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.pdfText,
                        shape: const StadiumBorder(),
                      ),
                      child: Text(l10n.text('cancel')),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommunityFoundPage extends StatelessWidget {
  const _CommunityFoundPage();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
              ),
            ),
            const Spacer(),
            Text(
              l10n.text('community_found'),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                l10n.text('nearby_community_description'),
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
              ),
            ),
            const SizedBox(height: 30),
            const _CommunityCard(),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                children: [
                  _ProductionActionButton(
                    label: l10n.text('accept'),
                    onPressed: () {
                      _message(context, 'Community berhasil dipilih');
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.pdfText,
                        shape: const StadiumBorder(),
                      ),
                      child: Text(l10n.text('search_again')),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommunityCard extends StatelessWidget {
  const _CommunityCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Color(0xFF00C878),
                child: Icon(Icons.volunteer_activism, color: Colors.white),
              ),
              Spacer(),
              Icon(Icons.north_east),
            ],
          ),
          SizedBox(height: 14),
          Text(
            'Yayasan Harapan',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8),
          Text(
            l10n.text('community_description'),
            style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 18,
                color: AppColors.pdfMuted,
              ),
              SizedBox(width: 5),
              Text(
                l10n.text('location'),
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
              Spacer(),
              Icon(Icons.phone_outlined, size: 18, color: AppColors.pdfMuted),
              SizedBox(width: 5),
              Text(
                '0812 3456 7890',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.info_outline, size: 18, color: AppColors.pdfMuted),
              SizedBox(width: 5),
              Text(
                l10n.text('non_profit'),
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
              Spacer(),
              Icon(Icons.groups_outlined, size: 18, color: AppColors.pdfMuted),
              SizedBox(width: 5),
              Text(
                l10n.text('beneficiaries'),
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
