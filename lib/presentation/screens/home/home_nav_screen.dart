import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../bloc/nav/nav_bloc.dart';
import '../cart/cart_screen.dart';
import '../products/products_screen.dart';
import '../wishlist/wishlist_screen.dart';

class HomeNavScreen extends StatelessWidget {
  const HomeNavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NavBloc>(
      create: (_) => NavBloc(),
      child: BlocBuilder<NavBloc, NavState>(
        builder: (BuildContext context, NavState state) {
          final List<Widget> pages = <Widget>[
            const ProductsScreen(),
            const WishlistScreen(),
            const CartScreen(),
          ];
          return Scaffold(
            body: pages[state.index],
            backgroundColor: UIColor.background,
            bottomNavigationBar: NavigationBar(
              labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
              selectedIndex: state.index,
              onDestinationSelected: (int i) => context.read<NavBloc>().add(NavTabChanged(i)),
              destinations: <NavigationDestination>[
                NavigationDestination(
                  icon: SvgPicture.asset(
                    'assets/icons/home.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      state.index == 0 ? UIColor.brand : UIColor.iconMuted,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: SvgPicture.asset(
                    'assets/icons/heart.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      state.index == 1 ? UIColor.brand : UIColor.iconMuted,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: 'Favorites',
                ),
                NavigationDestination(
                  icon: SvgPicture.asset(
                    'assets/icons/basket.svg',
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      state.index == 2 ? UIColor.brand : UIColor.iconMuted,
                      BlendMode.srcIn,
                    ),
                  ),
                  label: 'Cart',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}


