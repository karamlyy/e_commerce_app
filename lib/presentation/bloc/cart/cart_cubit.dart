import 'package:e_commerce_app/presentation/bloc/cart/cart_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/cart_repository.dart';
import '../../../models/product.dart';


class CartCubit extends Cubit<CartState> {
  CartCubit(this._repository) : super(const CartState.initial());

  final CartRepository _repository;

  void add(Product product) {
    _repository.addProduct(product);
    _emitFromRepo();
  }

  void removeOne(Product product) {
    _repository.removeProduct(product);
    _emitFromRepo();
  }

  void removeAll(Product product) {
    _repository.removeProductCompletely(product);
    _emitFromRepo();
  }

  void clear() {
    _repository.clear();
    _emitFromRepo();
  }

  void _emitFromRepo() {
    emit(state.copyWith(items: _repository.getItems(), total: _repository.totalPrice()));
  }
}



