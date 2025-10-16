part of 'cart_bloc.dart';

class CartState extends Equatable {
  const CartState({required this.items, required this.total});

  const CartState.initial() : items = const <Product, int>{}, total = 0.0;

  final Map<Product, int> items;
  final double total;

  CartState copyWith({Map<Product, int>? items, double? total}) {
    return CartState(
      items: items ?? this.items,
      total: total ?? this.total,
    );
  }

  @override
  List<Object?> get props => <Object?>[items, total];
}


