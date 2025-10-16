part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class CartItemAdded extends CartEvent {
  const CartItemAdded(this.product);
  final Product product;
}

class CartItemRemovedOne extends CartEvent {
  const CartItemRemovedOne(this.product);
  final Product product;
}

class CartItemRemovedAll extends CartEvent {
  const CartItemRemovedAll(this.product);
  final Product product;
}

class CartCleared extends CartEvent {
  const CartCleared();
}



