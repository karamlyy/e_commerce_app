part of 'products_bloc.dart';

abstract class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class ProductsRefreshed extends ProductsEvent {
  const ProductsRefreshed();
}

class ProductsNextPageRequested extends ProductsEvent {
  const ProductsNextPageRequested();
}



