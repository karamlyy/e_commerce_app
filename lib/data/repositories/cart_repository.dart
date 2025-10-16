import '../../models/product.dart';

class CartRepository {
  final Map<int, int> _productIdToQuantity = <int, int>{};
  final Map<int, Product> _productIdToProduct = <int, Product>{};

  void addProduct(Product product) {
    _productIdToProduct[product.id] = product;
    _productIdToQuantity.update(product.id, (int value) => value + 1, ifAbsent: () => 1);
  }

  void removeProduct(Product product) {
    if (!_productIdToQuantity.containsKey(product.id)) return;
    final int current = _productIdToQuantity[product.id] ?? 0;
    if (current <= 1) {
      _productIdToQuantity.remove(product.id);
      _productIdToProduct.remove(product.id);
    } else {
      _productIdToQuantity[product.id] = current - 1;
    }
  }

  void removeProductCompletely(Product product) {
    _productIdToQuantity.remove(product.id);
    _productIdToProduct.remove(product.id);
  }

  Map<Product, int> getItems() {
    final Map<Product, int> items = <Product, int>{};
    for (final MapEntry<int, int> entry in _productIdToQuantity.entries) {
      final Product? product = _productIdToProduct[entry.key];
      if (product != null) {
        items[product] = entry.value;
      }
    }
    return items;
  }

  double totalPrice() {
    double total = 0.0;
    for (final MapEntry<Product, int> entry in getItems().entries) {
      total += entry.key.price * entry.value;
    }
    return total;
  }

  void clear() {
    _productIdToQuantity.clear();
    _productIdToProduct.clear();
  }
}



