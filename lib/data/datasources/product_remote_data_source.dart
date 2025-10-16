import 'package:dio/dio.dart';

import '../../models/product.dart';
import '../endpoints/product_endpoints.dart';

class ProductRemoteDataSource {
  ProductRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<Product>> fetchProducts({int limit = 20, int skip = 0}) async {
    final ProductsEndpoint endpoint = ProductsEndpoint(limit: limit, skip: skip);
    final Response<dynamic> response = await _dio.get(endpoint.route, queryParameters: endpoint.queryParameters);

    if ((response.statusCode ?? 0) >= 200 && (response.statusCode ?? 0) < 400 && response.data is List<dynamic>) {
      final List<dynamic> items = response.data as List<dynamic>;
      final List<Product> products = items
          .map((dynamic e) => Product.fromJson(e as Map<String, dynamic>))
          .toList();

      final int start = skip.clamp(0, products.length);
      final int end = (skip + limit).clamp(0, products.length);
      return products.sublist(start, end);
    }
    throw DioException.badResponse(
      statusCode: response.statusCode ?? 500,
      requestOptions: response.requestOptions,
      response: response,
    );
  }

  Future<Product> fetchProductById(int id) async {
    final ProductByIdEndpoint endpoint = ProductByIdEndpoint(id);
    final Response<dynamic> response = await _dio.get(endpoint.route);
    if ((response.statusCode ?? 0) >= 200 && (response.statusCode ?? 0) < 400 && response.data is Map<String, dynamic>) {
      return Product.fromJson(response.data as Map<String, dynamic>);
    }
    throw DioException.badResponse(
      statusCode: response.statusCode ?? 500,
      requestOptions: response.requestOptions,
      response: response,
    );
  }
}


