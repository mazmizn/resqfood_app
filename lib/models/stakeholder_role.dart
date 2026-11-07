import 'package:flutter/material.dart';

enum StakeholderRole { umkm, buyer, surplusCommunity, wasteCommunity }

extension StakeholderRoleInfo on StakeholderRole {
  String get title => switch (this) {
        StakeholderRole.umkm => 'UMKM Kuliner',
        StakeholderRole.buyer => 'Pembeli',
        StakeholderRole.surplusCommunity => 'Komunitas Pangan Surplus',
        StakeholderRole.wasteCommunity => 'Komunitas Pengelola Limbah',
      };

  String get subtitle => switch (this) {
        StakeholderRole.umkm => 'Kelola usaha dan surplus makanan',
        StakeholderRole.buyer => 'Temukan makanan berkualitas dengan harga hemat',
        StakeholderRole.surplusCommunity => 'Selamatkan dan distribusikan pangan surplus',
        StakeholderRole.wasteCommunity => 'Kelola limbah untuk lingkungan yang lebih baik',
      };

  IconData get icon => switch (this) {
        StakeholderRole.umkm => Icons.storefront_outlined,
        StakeholderRole.buyer => Icons.shopping_bag_outlined,
        StakeholderRole.surplusCommunity => Icons.volunteer_activism_outlined,
        StakeholderRole.wasteCommunity => Icons.recycling_outlined,
      };

  List<String> get tabs => switch (this) {
        StakeholderRole.umkm => ['Beranda', 'Produksi', 'Surplus', 'Laporan', 'Profil'],
        StakeholderRole.buyer => ['Beranda', 'Jelajahi', 'Pesanan', 'Favorit', 'Profil'],
        StakeholderRole.surplusCommunity => [
            'Beranda',
            'Jelajahi',
            'Pengumpulan',
            'Distribusi',
            'Profil'
          ],
        StakeholderRole.wasteCommunity => [
            'Beranda',
            'Jelajahi',
            'Pengumpulan',
            'Pengolahan',
            'Profil'
          ],
      };
}
