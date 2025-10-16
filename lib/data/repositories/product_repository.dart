import '../datasources/product_remote_data_source.dart';
import '../../models/product.dart';

class ProductRepository {
  ProductRepository({required this.remoteDataSource});

  final ProductRemoteDataSource remoteDataSource;

  Future<List<Product>> getProducts({required int page, int pageSize = 20}) async {
    final int skip = (page - 1) * pageSize;
    return remoteDataSource.fetchProducts(limit: pageSize, skip: skip);
  }

  Future<Product> getProduct(int id) => remoteDataSource.fetchProductById(id);
}



