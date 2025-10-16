import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/product_repository.dart';
import '../../../models/product.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  ProductsBloc(this._repository) : super(const ProductsState.initial()) {
    on<ProductsRefreshed>(_onRefreshed);
    on<ProductsNextPageRequested>(_onNextPageRequested);
  }

  final ProductRepository _repository;

  Future<void> _onRefreshed(ProductsRefreshed event, Emitter<ProductsState> emit) async {
    emit(const ProductsState.initial());
    add(const ProductsNextPageRequested());
  }

  Future<void> _onNextPageRequested(ProductsNextPageRequested event, Emitter<ProductsState> emit) async {
    if (state.isLoading || !state.hasMore) return;
    emit(state.copyWith(isLoading: true));
    try {
      final int nextPage = state.page + 1;
      final List<Product> products = await _repository.getProducts(page: nextPage);
      emit(state.copyWith(
        page: nextPage,
        items: <Product>[...state.items, ...products],
        isLoading: false,
        hasMore: products.isNotEmpty,
      ));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }
}



