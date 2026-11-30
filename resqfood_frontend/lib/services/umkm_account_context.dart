import 'package:shared_preferences/shared_preferences.dart';

class UmkmAccountContext {
  static const accountIdKey = 'resqfood.account_id';

  static Future<int> requireAccountId() async {
    final preferences = await SharedPreferences.getInstance();
    final accountId = preferences.getInt(accountIdKey);
    if (accountId == null) {
      throw StateError('Akun UMKM belum login.');
    }
    return accountId;
  }
}
