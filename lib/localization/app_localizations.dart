import 'package:flutter/material.dart';

enum AppLanguage {
  indonesian('id', 'Bahasa Indonesia'),
  english('en', 'English');

  const AppLanguage(this.code, this.label);

  final String code;
  final String label;

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String? code) => values.firstWhere(
    (language) => language.code == code,
    orElse: () => AppLanguage.indonesian,
  );
}

class AppLocalizations {
  const AppLocalizations(this.language);

  final AppLanguage language;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        const AppLocalizations(AppLanguage.indonesian);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  String text(String key) => _translations[language]?[key] ?? key;

  static const _translations = <AppLanguage, Map<String, String>>{
    AppLanguage.indonesian: {
      'choose_language': 'Pilih bahasa',
      'choose_language_subtitle':
          'Pilih bahasa yang ingin digunakan di ResQFood.',
      'continue': 'Lanjutkan',
      'language': 'Bahasa',
      'language_settings': 'Pengaturan Bahasa',
      'language_settings_subtitle': 'Pilih bahasa aplikasi Anda.',
      'indonesian': 'Bahasa Indonesia',
      'english': 'English',
      'welcome_back': 'Selamat datang kembali!',
      'login_subtitle': 'Masuk ke akun Anda untuk melanjutkan.',
      'phone_number': 'Nomor Telepon',
      'password': 'Kata Sandi',
      'enter_password': 'Masukkan kata sandi',
      'remember_me': 'Ingat saya',
      'forgot_password': 'Lupa kata sandi??',
      'login': 'Masuk',
      'dont_have_account': 'Belum punya akun? ',
      'sign_up': 'Daftar',
      'home': 'Beranda',
      'production': 'Produksi',
      'rescue': 'Penyelamatan',
      'profile': 'Profil',
      'personal_information': 'Informasi Pribadi',
      'shop_information': 'Informasi Toko',
      'customer_service': 'Layanan Pelanggan',
      'faq': 'FAQ',
      'logout': 'Keluar',
      'cancel': 'Batal',
      'save_changes': 'Simpan Perubahan',
      'onboarding_title_1': "Jangan Biarkan Makanan Baik\nTerbuang",
      'onboarding_description_1': 'ResQFood membantu mengurangi produk surplus dan mencegah makanan yang masih layak berakhir sebagai limbah.',
      'onboarding_title_2': 'Produksi Secukupnya,\nKurangi Limbah',
      'onboarding_description_2': 'Dapatkan rekomendasi produksi berdasarkan permintaan untuk membantu mencegah produksi berlebih.',
      'onboarding_title_3': 'Berikan Produk Anda\nKesempatan Kedua',
      'onboarding_description_3': 'Jual, donasikan, atau distribusikan kembali produk yang tidak terjual kepada orang dan organisasi yang membutuhkan.',
      'next': 'Berikutnya',
      'get_started': 'Mulai',
      'good_afternoon': 'Selamat siang!',
      'bakery_update': 'Berikut pembaruan toko roti hari ini.',
      'search': 'Cari...',
      'todays_overview': 'Ringkasan Hari Ini',
      'view_detail': 'Lihat Detail',
      'produced': 'Diproduksi',
      'sold': 'Terjual',
      'remaining': 'Tersisa',
      'food_rescue': 'Penyelamatan Makanan',
      'view_all': 'Lihat Semua',
      'made_at': 'Dibuat pukul',
      'monitor_production': 'Pantau produksi pastry Anda',
      'start_new_production': 'Mulai Produksi Baru',
      'product': 'Produk',
      'optimal': 'Optimal',
      'production_life': 'Masa Produksi:',
      'all_product': 'Semua Produk',
      'manage_products': 'Lihat dan kelola semua produk Anda',
      'add_new_product': 'Tambah Produk Baru',
      'add_product': 'Tambah Produk',
      'product_image': 'Gambar Produk',
      'upload_image': 'Unggah gambar',
      'product_name': 'Nama Produk',
      'category': 'Kategori',
      'description': 'Deskripsi',
      'regular_price': 'Harga Normal',
      'start_production': 'Mulai Produksi',
      'production_plan_subtitle': 'Catat rencana produksi dan pantau risiko surplus berdasarkan prediksi permintaan.',
      'product_to_produce': 'Produk yang Diproduksi',
      'production_quantity': 'Jumlah Produksi',
      'production_date': 'Tanggal Produksi',
      'production_time': 'Waktu Produksi',
      'recommended': 'Rekomendasi:',
      'rescue_subtitle': 'Berikan makanan surplus kesempatan kedua',
      'rescue_overview': 'Ringkasan Penyelamatan',
      'surplus_total': 'Total Surplus',
      'donation': 'Donasi',
      'waste': 'Limbah',
      'start_rescue': 'Mulai Penyelamatan',
      'find_community': 'Cari Komunitas',
      'pickup_method': 'Metode Pengambilan',
      'pickup_deadline': 'Batas Waktu Pengambilan',
      'notes_optional': 'Catatan (Opsional)',
      'searching_communities': 'Mencari Komunitas...',
      'keep_waiting': 'Tetap Menunggu',
      'community_found': 'Komunitas Ditemukan!',
      'accept': 'Terima',
      'search_again': 'Cari Lagi',
      'completed': 'Selesai',
      'rating': 'Rating',
      'likes': 'Suka',
      'ranking': 'Peringkat',
      'change_password': 'Ubah Kata Sandi',
      'full_name': 'Nama Lengkap',
      'email_address': 'Alamat Email',
      'business_name': 'Nama Usaha',
      'business_address': 'Alamat Usaha',
      'support_hours': 'Jam layanan: Senin - Jumat, 09.00 - 17.00',
      'personal_subtitle': 'Kelola informasi akun pribadi Anda.',
      'shop_subtitle': 'Pastikan informasi toko selalu akurat dan terbaru.',
      'customer_subtitle': 'Kami siap membantu akun ResQFood Anda.',
      'faq_subtitle': 'Temukan jawaban atas pertanyaan umum tentang ResQFood.',
    },
    AppLanguage.english: {
      'choose_language': 'Choose your language',
      'choose_language_subtitle':
          'Choose the language you want to use in ResQFood.',
      'continue': 'Continue',
      'language': 'Language',
      'language_settings': 'Language Settings',
      'language_settings_subtitle': 'Choose your application language.',
      'indonesian': 'Bahasa Indonesia',
      'english': 'English',
      'welcome_back': 'Welcome back!',
      'login_subtitle': 'Log in to your account to continue.',
      'phone_number': 'Phone Number',
      'password': 'Password',
      'enter_password': 'Enter password',
      'remember_me': 'Remember me',
      'forgot_password': 'Forgot password??',
      'login': 'Login',
      'dont_have_account': "Don't have an account? ",
      'sign_up': 'Sign Up',
      'home': 'Home',
      'production': 'Production',
      'rescue': 'Rescue',
      'profile': 'Profile',
      'personal_information': 'Personal Information',
      'shop_information': 'Shop Information',
      'customer_service': 'Customer Service',
      'faq': 'FAQ',
      'logout': 'Logout',
      'cancel': 'Cancel',
      'save_changes': 'Save Changes',
      'onboarding_title_1': "Don't Let Good Food\nGo to Waste",
      'onboarding_description_1': 'ResQFood helps reduce surplus products and prevent perfectly good food from ending up as waste.',
      'onboarding_title_2': 'Produce Just Enough,\nReduce Waste',
      'onboarding_description_2': 'Get production recommendations based on demand to help prevent overproduction.',
      'onboarding_title_3': 'Give Your Products a\nSecond Chance',
      'onboarding_description_3': 'Sell, donate, or redistribute unsold products to people and organizations that can put them to good use.',
      'next': 'Next',
      'get_started': 'Get Started',
      'good_afternoon': 'Good afternoon!',
      'bakery_update': "Here's today's bakery update.",
      'search': 'Search...',
      'todays_overview': "Today's Overview",
      'view_detail': 'View Detail',
      'produced': 'Produced',
      'sold': 'Sold',
      'remaining': 'Remaining',
      'food_rescue': 'Food Rescue',
      'view_all': 'View All',
      'made_at': 'Made at',
      'monitor_production': 'Monitor your pastry production',
      'start_new_production': 'Start New Production',
      'product': 'Product',
      'optimal': 'Optimal',
      'production_life': 'Production Life:',
      'all_product': 'All Product',
      'manage_products': 'View and manage all your products',
      'add_new_product': 'Add New Product',
      'add_product': 'Add Product',
      'product_image': 'Product Image',
      'upload_image': 'Upload image',
      'product_name': 'Product Name',
      'category': 'Category',
      'description': 'Description',
      'regular_price': 'Regular Price',
      'start_production': 'Start Production',
      'production_plan_subtitle': 'Record your production plan and monitor surplus risk based on demand prediction.',
      'product_to_produce': 'Product to Produce',
      'production_quantity': 'Production Quantity',
      'production_date': 'Production Date',
      'production_time': 'Production Time',
      'recommended': 'Recommended:',
      'rescue_subtitle': 'Give surplus food a second chance',
      'rescue_overview': 'Rescue Overview',
      'surplus_total': 'Surplus Total',
      'donation': 'Donation',
      'waste': 'Waste',
      'start_rescue': 'Start Rescue',
      'find_community': 'Find a Community',
      'pickup_method': 'Pickup Method',
      'pickup_deadline': 'Pickup Deadline',
      'notes_optional': 'Notes (Optional)',
      'searching_communities': 'Searching for Communities...',
      'keep_waiting': 'Keep Waiting',
      'community_found': 'Community Found!',
      'accept': 'Accept',
      'search_again': 'Search Again',
      'completed': 'Completed',
      'rating': 'Rating',
      'likes': 'Likes',
      'ranking': 'Ranking',
      'change_password': 'Change Password',
      'full_name': 'Full Name',
      'email_address': 'Email Address',
      'business_name': 'Business Name',
      'business_address': 'Business Address',
      'support_hours': 'Support hours: Monday - Friday, 09:00 - 17:00',
      'personal_subtitle': 'Manage your personal account information.',
      'shop_subtitle': 'Keep your store information accurate and up to date.',
      'customer_subtitle': 'We are here to help with your ResQFood account.',
      'faq_subtitle': 'Find answers to common questions about ResQFood.',
    },
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['id', 'en'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(AppLanguage.fromCode(locale.languageCode));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

extension AppLocalizationsBuildContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
