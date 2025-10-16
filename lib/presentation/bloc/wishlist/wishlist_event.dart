part of 'wishlist_bloc.dart';

abstract class WishlistEvent extends Equatable {
  const WishlistEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class WishlistLoaded extends WishlistEvent {
  const WishlistLoaded();
}

class WishlistItemAdded extends WishlistEvent {
  const WishlistItemAdded(this.product);
  final Product product;
}

class WishlistItemRemoved extends WishlistEvent {
  const WishlistItemRemoved(this.product);
  final Product product;
}



