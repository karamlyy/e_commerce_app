import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../models/product.dart';

class WishlistRepository {
  WishlistRepository({required this.sharedPreferences});

  final SharedPreferences sharedPreferences;
  static const String _key = 'wishlist_products';

  Future<void> add(Product product) async {
    final List<Product> products = await getAll();
    if (products.any((Product p) => p.id == product.id)) return;
    products.add(product);
    await _save(products);
  }

  Future<void> remove(Product product) async {
    final List<Product> products = await getAll();
    products.removeWhere((Product p) => p.id == product.id);
    await _save(products);
  }

  Future<List<Product>> getAll() async {
    final String? jsonString = sharedPreferences.getString(_key);
    if (jsonString == null || jsonString.isEmpty) return <Product>[];
    final List<dynamic> list = json.decode(jsonString) as List<dynamic>;
    return list
        .map((dynamic e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _save(List<Product> products) async {
    final String jsonString = json.encode(products.map((Product p) => p.toJson()).toList());
    await sharedPreferences.setString(_key, jsonString);
  }
}



