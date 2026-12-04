import 'dart:convert';

import 'package:http/http.dart' as http;

import 'umkm_account_context.dart';

class DailySalesStatus {
  DailySalesStatus({
    required this.id,
    required this.productionId,
    required this.statusDate,
    required this.soldQuantity,
    required this.remainingQuantity,
  });

  final int? id;
  final String productionId;
  final String statusDate;
  final int soldQuantity;
  final int remainingQuantity;

  factory DailySalesStatus.fromJson(Map<String, dynamic> json) {
    return DailySalesStatus(
      id: (json['id'] as num?)?.toInt(),
      productionId: json['production_id'] as String,
      statusDate: json['status_date'].toString().substring(0, 10),
      soldQuantity: (json['sold_quantity'] as num).toInt(),
      remainingQuantity: (json['remaining_quantity'] as num).toInt(),
    );
  }
}

class DailySalesStatusApi {
  static const _baseUrl = 'https://resqfoodapp-production.up.railway.app/api/daily-sales-statuses';

  Future<List<DailySalesStatus>> index(String date) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.get(Uri.parse('$_baseUrl?date=$date&account_id=$accountId'));
    _check(response);
    return (jsonDecode(response.body) as List)
        .map((item) => DailySalesStatus.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<DailySalesStatus> save({
    required String productionId,
    required String statusDate,
    required int soldQuantity,
    required int remainingQuantity,
    int? id,
  }) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final body = {
      'account_id': accountId,
      'production_id': productionId,
      'status_date': statusDate,
      'sold_quantity': soldQuantity,
      'remaining_quantity': remainingQuantity,
    };
    final response = id == null
        ? await http.post(Uri.parse(_baseUrl), headers: {'Content-Type': 'application/json'}, body: jsonEncode(body))
        : await http.put(Uri.parse('$_baseUrl/$id'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'account_id': accountId, 'sold_quantity': soldQuantity, 'remaining_quantity': remainingQuantity}));
    _check(response);
    return DailySalesStatus.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  void _check(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('API request failed (${response.statusCode}): ${response.body}');
    }
  }
}
