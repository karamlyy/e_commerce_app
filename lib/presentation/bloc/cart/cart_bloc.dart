import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/cart_repository.dart';
import '../../../models/product.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc(this._repository) : super(const CartState.initial()) {
    on<CartItemAdded>(_onAdded);
    on<CartItemRemovedOne>(_onRemovedOne);
    on<CartItemRemovedAll>(_onRemovedAll);
    on<CartCleared>(_onCleared);
  }

  final CartRepository _repository;

  void _emitFromRepo(Emitter<CartState> emit) {
    emit(state.copyWith(items: _repository.getItems(), total: _repository.totalPrice()));
  }

  void _onAdded(CartItemAdded event, Emitter<CartState> emit) {
    _repository.addProduct(event.product);
    _emitFromRepo(emit);
  }

  void _onRemovedOne(CartItemRemovedOne event, Emitter<CartState> emit) {
    _repository.removeProduct(event.product);
    _emitFromRepo(emit);
  }

  void _onRemovedAll(CartItemRemovedAll event, Emitter<CartState> emit) {
    _repository.removeProductCompletely(event.product);
    _emitFromRepo(emit);
  }

  void _onCleared(CartCleared event, Emitter<CartState> emit) {
    _repository.clear();
    _emitFromRepo(emit);
  }
}



