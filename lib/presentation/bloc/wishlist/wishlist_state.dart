part of 'wishlist_bloc.dart';

class WishlistState extends Equatable {
  const WishlistState({required this.items});

  const WishlistState.initial() : items = const <Product>[];

  final List<Product> items;

  WishlistState copyWith({List<Product>? items}) {
    return WishlistState(items: items ?? this.items);
  }

  @override
  List<Object?> get props => <Object?>[items];
}


