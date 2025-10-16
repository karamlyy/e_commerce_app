import '../../core/network/endpoint.dart';
import '../../core/network/api_routes.dart';

class ProductsEndpoint extends Endpoint {
  ProductsEndpoint({this.limit, this.skip});

  final int? limit;
  final int? skip;

  @override
  String get route => ApiRoutes.products;

  @override
  HttpMethod get httpMethod => HttpMethod.get;

  @override
  Map<String, dynamic>? get queryParameters => <String, dynamic>{
        if (limit != null) 'limit': limit,
        if (skip != null) 'skip': skip,
      };
}

class ProductByIdEndpoint extends Endpoint {
  ProductByIdEndpoint(this.id);

  final int id;

  @override
  String get route => ApiRoutes.productById(id);

  @override
  HttpMethod get httpMethod => HttpMethod.get;
}



