part of 'products_bloc.dart';

class ProductsState extends Equatable {
  const ProductsState({
    required this.items,
    required this.page,
    required this.isLoading,
    required this.hasMore,
  });

  const ProductsState.initial()
      : items = const <Product>[],
        page = 0,
        isLoading = false,
        hasMore = true;

  final List<Product> items;
  final int page;
  final bool isLoading;
  final bool hasMore;

  ProductsState copyWith({
    List<Product>? items,
    int? page,
    bool? isLoading,
    bool? hasMore,
  }) {
    return ProductsState(
      items: items ?? this.items,
      page: page ?? this.page,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
    );
  }

  @override
  List<Object?> get props => <Object?>[items, page, isLoading, hasMore];
}


