import 'package:e_commerce_app/presentation/routes/app_router.dart';
import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:e_commerce_app/presentation/widgets/primary_text.dart';
import 'package:e_commerce_app/core/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../models/product.dart';
import '../../widgets/wishlist_product_card.dart';
import '../../bloc/wishlist/wishlist_bloc.dart';
import '../../bloc/cart/cart_bloc.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const PrimaryText('Wishlist', size: 24),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 24.0.w),
            child: GestureDetector(
              onTap: () async {
                AuthService.logout();
                if (context.mounted) {
                  context.go(AppRouter.login);
                }
              },
              child: Container(
                width: 32.w,
                height: 32.h,
                decoration: BoxDecoration(
                  color: UIColor.iconBg,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Icon(Icons.logout, color: UIColor.brand, size: 18.w),
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<WishlistBloc, WishlistState>(
        builder: (BuildContext context, WishlistState state) {
          if (state.items.isEmpty) {
            return const Center(child: Text('Wishlist empty'));
          }
          final List<Product> items = state.items;
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (BuildContext context, int index) {
              final Product product = items[index];
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                child: WishlistProductCard(
                  product: product,
                  onTap: () => context.go('/home/details/${product.id}'),
                  onAddToCart: () {
                    context.read<CartBloc>().add(CartItemAdded(product));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Added to cart')),
                    );
                  },
                  onRemove: () => context.read<WishlistBloc>().add(WishlistItemRemoved(product)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
