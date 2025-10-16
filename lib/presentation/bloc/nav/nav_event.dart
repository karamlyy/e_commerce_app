part of 'nav_bloc.dart';

abstract class NavEvent extends Equatable {
  const NavEvent();
  @override
  List<Object?> get props => <Object?>[];
}

class NavTabChanged extends NavEvent {
  const NavTabChanged(this.index);
  final int index;
  @override
  List<Object?> get props => <Object?>[index];
}



