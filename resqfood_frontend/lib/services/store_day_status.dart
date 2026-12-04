import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'umkm_account_context.dart';

class StoreDayStatus {
  static final closedDate = ValueNotifier<String?>(null);
  static String _key(String date) => 'resqfood.store_closed.$date';

  static Future<bool> isClosed(String date) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    try {
      final response = await http.get(Uri.parse('https://resqfoodapp-production.up.railway.app/api/store-day-status?account_id=$accountId&date=$date'));
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final closed = (jsonDecode(response.body) as Map<String, dynamic>)['closed'] == true;
        final preferences = await SharedPreferences.getInstance();
        await preferences.setBool(_key(date), closed);
        return closed;
      }
    } catch (_) {}
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_key(date)) ?? false;
  }

  static Future<void> close(String date) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.post(
      Uri.parse('https://resqfoodapp-production.up.railway.app/api/store-day-status/close'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'account_id': accountId, 'date': date}),
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Gagal menutup toko');
    }
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_key(date), true);
    closedDate.value = date;
  }
}
