import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/cart/cart_screen.dart';
import '../screens/login/login_screen.dart';
import '../screens/product_details/product_details_screen.dart';
import '../screens/products/products_screen.dart';
import '../screens/wishlist/wishlist_screen.dart';
import '../screens/home/home_nav_screen.dart';
import '../screens/welcome/welcome_screen.dart';

class AppRouter {
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String home = '/home';
  static const String products = '/products';
  static const String productDetails = '/product/:id';
  static const String cart = '/cart';
  static const String wishlist = '/wishlist';

  static GoRouter create({required bool authorized}) {
    return GoRouter(
      initialLocation: authorized ? home : welcome,
      routes: <RouteBase>[
        GoRoute(
          path: welcome,
          name: 'welcome',
          builder: (BuildContext context, GoRouterState state) => const WelcomeScreen(),
        ),
        GoRoute(
          path: login,
          name: 'login',
          builder: (BuildContext context, GoRouterState state) => const LoginScreen(),
        ),
        GoRoute(
          path: home,
          name: 'home',
          builder: (BuildContext context, GoRouterState state) => const HomeNavScreen(),
          routes: <RouteBase>[
            GoRoute(
              path: 'details/:id',
              name: 'home_product_details',
              builder: (BuildContext context, GoRouterState state) {
                final int id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
                return ProductDetailsScreen(productId: id);
              },
            ),
          ],
        ),
        GoRoute(
          path: products,
          name: 'products',
          builder: (BuildContext context, GoRouterState state) => const ProductsScreen(),
        ),
        GoRoute(
          path: cart,
          name: 'cart',
          builder: (BuildContext context, GoRouterState state) => const CartScreen(),
        ),
        GoRoute(
          path: wishlist,
          name: 'wishlist',
          builder: (BuildContext context, GoRouterState state) => const WishlistScreen(),
        ),
      ],
    );
  }
}


