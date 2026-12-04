import 'dart:convert';

import 'package:http/http.dart' as http;

class UmkmAuthApi {
  static const _baseUrl = 'https://resqfoodapp-production.up.railway.app/api/umkm';

  Future<Map<String, dynamic>> login({required String phone, required String password}) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'phone': phone, 'password': password}),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Login gagal');
    }
    if (response.body.isEmpty) return {};
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<void> register({
    required String fullName,
    required String phone,
    required String password,
    required String storeName,
    String? storeImagePath,
    required String description,
    required String address,
    required String foodCategory,
    required String operationalHours,
  }) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'full_name': fullName,
        'phone': phone,
        'password': password,
        'store_name': storeName,
        'store_image_path': storeImagePath,
        'description': description,
        'address': address,
        'food_category': foodCategory,
        'operational_hours': operationalHours,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Registrasi gagal');
    }
  }

  Future<void> requestPasswordOtp(String phone) async {
    await _post('password/request-otp', {'phone': phone});
  }

  Future<String> verifyPasswordOtp({required String phone, required String otp}) async {
    final data = await _post('password/verify-otp', {'phone': phone, 'otp': otp});
    return data['reset_token'] as String;
  }

  Future<void> resetPassword({
    required String phone,
    required String resetToken,
    required String password,
  }) async {
    await _post('password/reset', {
      'phone': phone,
      'reset_token': resetToken,
      'password': password,
      'password_confirmation': password,
    });
  }

  Future<Map<String, dynamic>> _post(String path, Map<String, dynamic> body) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/$path'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Request gagal');
    }
    if (response.body.isEmpty) return {};
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

}
