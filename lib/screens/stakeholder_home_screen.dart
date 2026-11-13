import 'package:flutter/material.dart';

import '../models/stakeholder_role.dart';
import 'umkm_home_screen.dart';
import '../theme/app_theme.dart';

class StakeholderHomeScreen extends StatefulWidget {
  const StakeholderHomeScreen({required this.role, super.key});

  final StakeholderRole role;

  @override
  State<StakeholderHomeScreen> createState() => _StakeholderHomeScreenState();
}

class _StakeholderHomeScreenState extends State<StakeholderHomeScreen> {
  int selectedTab = 0;
  bool notificationsRead = false;

  @override
  Widget build(BuildContext context) {
    if (widget.role == StakeholderRole.umkm) {
      return const UmkmHomeScreen();
    }
    final tabs = widget.role.tabs;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Text(
          'ResQFood',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
        ),
        actions: [
          IconButton(
            tooltip: 'Notifikasi',
            onPressed: () => setState(() => notificationsRead = true),
            icon: Badge(
              isLabelVisible: !notificationsRead,
              child: const Icon(Icons.notifications_none_rounded),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: selectedTab,
        children: tabs
            .map(
              (tab) => _TabContent(
                role: widget.role,
                tab: tab,
                isHome: tab == tabs.first,
              ),
            )
            .toList(),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        destinations: tabs
            .map(
              (tab) => NavigationDestination(
                icon: Icon(_iconFor(tab)),
                selectedIcon: Icon(_iconFor(tab), color: AppColors.primary),
                label: tab,
              ),
            )
            .toList(),
      ),
    );
  }

  IconData _iconFor(String tab) => switch (tab) {
    'Beranda' => Icons.home_outlined,
    'Produksi' => Icons.inventory_2_outlined,
    'Surplus' => Icons.volunteer_activism_outlined,
    'Laporan' => Icons.bar_chart_rounded,
    'Jelajahi' => Icons.explore_outlined,
    'Pesanan' => Icons.receipt_long_outlined,
    'Favorit' => Icons.favorite_border_rounded,
    'Pengumpulan' => Icons.local_shipping_outlined,
    'Distribusi' => Icons.people_outline_rounded,
    'Pengolahan' => Icons.recycling_outlined,
    _ => Icons.person_outline_rounded,
  };
}

class _TabContent extends StatelessWidget {
  const _TabContent({
    required this.role,
    required this.tab,
    required this.isHome,
  });

  final StakeholderRole role;
  final String tab;
  final bool isHome;

  @override
  Widget build(BuildContext context) {
    if (!isHome) {
      return Center(
        child: Text(
          '$tab\nSegera hadir',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        Text(
          'Halo, ${role == StakeholderRole.buyer ? 'ResQFoodies' : 'Mitra ResQFood'}!',
          style: const TextStyle(color: AppColors.muted, fontSize: 14),
        ),
        const SizedBox(height: 4),
        const Text(
          'Apa kabar hari ini?',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 20),
        _SummaryCard(role: role),
        const SizedBox(height: 24),
        const Text(
          'Aksi cepat',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _QuickAction(icon: Icons.add_circle_outline, label: _actionLabel),
            const _QuickAction(
              icon: Icons.receipt_long_outlined,
              label: 'Lihat aktivitas',
            ),
            const _QuickAction(
              icon: Icons.analytics_outlined,
              label: 'Lihat laporan',
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Aktivitas terbaru',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        ...['Pesanan baru diterima', 'Data berhasil diperbarui'].map(
          (text) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const CircleAvatar(
              backgroundColor: Color(0xFFFFE9DF),
              child: Icon(
                Icons.check_rounded,
                color: AppColors.primary,
                size: 20,
              ),
            ),
            title: Text(
              text,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: const Text(
              'Hari ini, 09:30',
              style: TextStyle(color: AppColors.muted),
            ),
          ),
        ),
      ],
    );
  }

  String get _actionLabel => switch (role) {
    StakeholderRole.umkm => 'Tambah produksi',
    StakeholderRole.buyer => 'Cari makanan',
    StakeholderRole.surplusCommunity => 'Tambah pengumpulan',
    StakeholderRole.wasteCommunity => 'Tambah pengolahan',
  };
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.role});
  final StakeholderRole role;

  @override
  Widget build(BuildContext context) {
    final (label, value, icon) = switch (role) {
      StakeholderRole.umkm => (
        'Total surplus terselamatkan',
        '128 porsi',
        Icons.volunteer_activism_outlined,
      ),
      StakeholderRole.buyer => (
        'Pesanan aktif',
        '3 pesanan',
        Icons.receipt_long,
      ),
      StakeholderRole.surplusCommunity => (
        'Pangan didistribusikan',
        '246 porsi',
        Icons.people_outline,
      ),
      StakeholderRole.wasteCommunity => (
        'Limbah terolah',
        '84,5 kg',
        Icons.recycling_outlined,
      ),
    };
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 8),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Icon(icon, size: 52, color: Colors.white.withValues(alpha: .9)),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('$label dipilih'))),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 104,
        height: 92,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary, size: 25),
            const SizedBox(height: 7),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
