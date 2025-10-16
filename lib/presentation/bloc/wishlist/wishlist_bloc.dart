import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/wishlist_repository.dart';
import '../../../models/product.dart';

part 'wishlist_event.dart';
part 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc(this._repository) : super(const WishlistState.initial()) {
    on<WishlistLoaded>(_onLoaded);
    on<WishlistItemAdded>(_onAdded);
    on<WishlistItemRemoved>(_onRemoved);
  }

  final WishlistRepository _repository;

  Future<void> _onLoaded(WishlistLoaded event, Emitter<WishlistState> emit) async {
    final items = await _repository.getAll();
    emit(state.copyWith(items: items));
  }

  Future<void> _onAdded(WishlistItemAdded event, Emitter<WishlistState> emit) async {
    await _repository.add(event.product);
    add(const WishlistLoaded());
  }

  Future<void> _onRemoved(WishlistItemRemoved event, Emitter<WishlistState> emit) async {
    await _repository.remove(event.product);
    add(const WishlistLoaded());
  }
}



