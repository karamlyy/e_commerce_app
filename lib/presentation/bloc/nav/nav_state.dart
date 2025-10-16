part of 'nav_bloc.dart';

class NavState extends Equatable {
  const NavState({required this.index});

  final int index;

  @override
  List<Object?> get props => <Object?>[index];
}



