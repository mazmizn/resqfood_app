import 'dart:convert';

import 'package:http/http.dart' as http;

import 'umkm_account_context.dart';

class ProductionProduct {
  ProductionProduct({
    required this.id,
    required this.productName,
    required this.description,
    required this.category,
    required this.initialPrice,
    this.imagePath,
  });

  String id;
  String productName;
  String description;
  String category;
  int initialPrice;
  String? imagePath;

  factory ProductionProduct.fromJson(Map<String, dynamic> json) {
    return ProductionProduct(
      id: json['id'] as String,
      productName: json['product_name'] as String,
      description: (json['description'] ?? '') as String,
      category: json['category'] as String,
      initialPrice: (json['initial_price'] as num).toInt(),
      imagePath: json['image_path'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'product_name': productName,
        'description': description,
        'category': category,
        'initial_price': initialPrice,
        'image_path': imagePath,
      };
}

class ProductionProductApi {
  static const _baseUrl = 'https://resqfoodapp-production.up.railway.app/api/production-products';

  Future<List<ProductionProduct>> index() async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.get(Uri.parse('$_baseUrl?account_id=$accountId'));
    _check(response);
    return (jsonDecode(response.body) as List)
        .map((item) => ProductionProduct.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<ProductionProduct> create(ProductionProduct product) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.post(Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({...product.toJson(), 'account_id': accountId}));
    _check(response);
    return ProductionProduct.fromJson(jsonDecode(response.body));
  }

  Future<ProductionProduct> update(ProductionProduct product) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.put(Uri.parse('$_baseUrl/${product.id}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({...product.toJson(), 'account_id': accountId}));
    _check(response);
    return ProductionProduct.fromJson(jsonDecode(response.body));
  }

  Future<void> delete(String id) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.delete(Uri.parse('$_baseUrl/$id?account_id=$accountId'));
    _check(response);
  }

  void _check(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('API request failed (${response.statusCode})');
    }
  }
}

class ProductionPlan {
  ProductionPlan({
    required this.id,
    required this.productId,
    required this.productName,
    this.imagePath,
    this.initialPrice = 0,
    required this.quantity,
    required this.productionDate,
    required this.productionTime,
  });

  String id;
  String productId;
  String productName;
  String? imagePath;
  int initialPrice;
  int quantity;
  String productionDate;
  String productionTime;

  factory ProductionPlan.fromJson(Map<String, dynamic> json) {
    final product = json['product'] as Map<String, dynamic>?;
    return ProductionPlan(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      productName: product?['product_name'] as String? ?? 'Produk',
      imagePath: product?['image_path'] as String?,
      initialPrice: (product?['initial_price'] as num?)?.toInt() ?? 0,
      quantity: (json['quantity'] as num).toInt(),
      productionDate: json['production_date'] as String,
      productionTime: json['production_time'].toString().substring(0, 5),
    );
  }

  Map<String, dynamic> toJson() => {
        'product_id': productId,
        'quantity': quantity,
        'production_date': productionDate,
        'production_time': productionTime,
      };
}

class ProductionApi {
  static const _baseUrl = 'https://resqfoodapp-production.up.railway.app/api/productions';

  Future<List<ProductionPlan>> index() async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.get(Uri.parse('$_baseUrl?account_id=$accountId'));
    _check(response);
    return (jsonDecode(response.body) as List)
        .map((item) => ProductionPlan.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<ProductionPlan> create(ProductionPlan production) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.post(Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({...production.toJson(), 'account_id': accountId}));
    _check(response);
    return ProductionPlan.fromJson(jsonDecode(response.body));
  }

  Future<ProductionPlan> update(ProductionPlan production) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.put(Uri.parse('$_baseUrl/${production.id}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({...production.toJson(), 'account_id': accountId}));
    _check(response);
    return ProductionPlan.fromJson(jsonDecode(response.body));
  }

  Future<void> delete(String id) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.delete(Uri.parse('$_baseUrl/$id?account_id=$accountId'));
    _check(response);
  }

  void _check(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('API request failed (${response.statusCode})');
    }
  }
}

class SurplusSale {
  SurplusSale({
    required this.id,
    required this.productId,
    required this.productName,
    required this.surplusQuantity,
    required this.productionTime,
    required this.pickupDeadline,
    required this.normalPrice,
    required this.salePrice,
    this.imagePath,
    this.status = 'active',
  });

  String id;
  String productId;
  String productName;
  int surplusQuantity;
  String productionTime;
  String pickupDeadline;
  int normalPrice;
  int salePrice;
  String? imagePath;
  String status;

  factory SurplusSale.fromJson(Map<String, dynamic> json) {
    final product = json['product'] as Map<String, dynamic>?;
    return SurplusSale(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      productName: product?['product_name'] as String? ?? 'Produk',
      surplusQuantity: (json['surplus_quantity'] as num).toInt(),
      productionTime: json['production_time'].toString().replaceFirst('T', ' ').substring(0, 16),
      pickupDeadline: json['pickup_deadline'].toString().replaceFirst('T', ' ').substring(0, 16),
      normalPrice: (json['normal_price'] as num).toInt(),
      salePrice: (json['sale_price'] as num).toInt(),
      imagePath: json['image_path'] as String?,
      status: (json['status'] ?? 'active') as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'product_id': productId,
        'image_path': imagePath,
        'surplus_quantity': surplusQuantity,
        'production_time': productionTime,
        'pickup_deadline': pickupDeadline,
        'sale_price': salePrice,
        'status': status,
      };
}

class SurplusSaleApi {
  static const _baseUrl = 'https://resqfoodapp-production.up.railway.app/api/surplus-sales';

  Future<List<SurplusSale>> index() async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.get(Uri.parse('$_baseUrl?account_id=$accountId'));
    _check(response);
    return (jsonDecode(response.body) as List)
        .map((item) => SurplusSale.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<SurplusSale> create(SurplusSale sale) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.post(Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'}, body: jsonEncode({...sale.toJson(), 'account_id': accountId}));
    _check(response);
    return SurplusSale.fromJson(jsonDecode(response.body));
  }

  Future<SurplusSale> update(SurplusSale sale) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.put(Uri.parse('$_baseUrl/${sale.id}'),
        headers: {'Content-Type': 'application/json'}, body: jsonEncode({...sale.toJson(), 'account_id': accountId}));
    _check(response);
    return SurplusSale.fromJson(jsonDecode(response.body));
  }

  Future<void> delete(String id) async {
    final accountId = await UmkmAccountContext.requireAccountId();
    final response = await http.delete(Uri.parse('$_baseUrl/$id?account_id=$accountId'));
    _check(response);
  }

  void _check(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('API request failed (${response.statusCode}): ${response.body}');
    }
  }
}
