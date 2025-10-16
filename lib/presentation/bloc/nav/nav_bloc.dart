import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'nav_event.dart';
part 'nav_state.dart';

class NavBloc extends Bloc<NavEvent, NavState> {
  NavBloc() : super(const NavState(index: 0)) {
    on<NavTabChanged>((NavTabChanged event, Emitter<NavState> emit) {
      emit(NavState(index: event.index));
    });
  }
}



