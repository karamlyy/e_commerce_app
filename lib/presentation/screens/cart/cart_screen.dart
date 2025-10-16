import 'package:e_commerce_app/presentation/routes/app_router.dart';
import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:e_commerce_app/presentation/widgets/primary_text.dart';
import 'package:e_commerce_app/presentation/widgets/primary_button.dart';
import 'package:e_commerce_app/core/services/auth_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../models/product.dart';
import '../../bloc/cart/cart_bloc.dart';
import '../../widgets/basket_item_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UIColor.background,
      appBar: AppBar(
        title: const PrimaryText('Cart', size: 24),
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
      body: BlocBuilder<CartBloc, CartState>(
        builder: (BuildContext context, CartState state) {
          if (state.items.isEmpty) {
            return const Center(child: Text('Cart is empty'));
          }
          final List<MapEntry<Product, int>> entries = state.items.entries
              .toList();
          return Column(
            children: <Widget>[
              Expanded(
                child: ListView.separated(
                  itemCount: entries.length,
                  separatorBuilder: (_, __) => 12.verticalSpace,
                  itemBuilder: (BuildContext context, int index) {
                    final MapEntry<Product, int> entry = entries[index];
                    final Product product = entry.key;
                    final int qty = entry.value;
                    return Dismissible(
                      key: ValueKey<int>(product.id),
                      direction: DismissDirection.horizontal,
                      background: Container(
                        margin: EdgeInsets.symmetric(horizontal: 24.w),
                        alignment: Alignment.centerLeft,
                        color: UIColor.deleteSwipe,
                        padding: EdgeInsets.only(left: 24.w),
                        child: const Icon(
                          Icons.delete_outline,
                          color: Colors.white,
                        ),
                      ),
                      secondaryBackground: Container(
                        margin: EdgeInsets.symmetric(horizontal: 24.w),
                        alignment: Alignment.centerRight,
                        color: UIColor.deleteSwipe,
                        padding: EdgeInsets.only(right: 24.w),
                        child: const Icon(
                          Icons.delete_outline,
                          color: Colors.white,
                        ),
                      ),
                      onDismissed: (_) {
                        context.read<CartBloc>().add(
                          CartItemRemovedAll(product),
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: BasketItemCard(
                          product: product,
                          quantity: qty,
                          onDecrease: () => context.read<CartBloc>().add(
                            CartItemRemovedOne(product),
                          ),
                          onIncrease: () => context.read<CartBloc>().add(
                            CartItemAdded(product),
                          ),
                          onRemoveAll: () => context.read<CartBloc>().add(
                            CartItemRemovedAll(product),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: EdgeInsets.all(24).r,
                decoration: const BoxDecoration(
                  color: UIColor.background,
                  border: Border(
                    top: BorderSide(color: UIColor.border, width: 1),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const PrimaryText(
                          'Cart total',
                          size: 14,
                          color: UIColor.textGray,
                        ),
                        4.verticalSpace,
                        PrimaryText(
                          state.total.toStringAsFixed(2),
                          weight: FontWeight.w700,
                          size: 20,
                        ),
                      ],
                    ),
                    24.horizontalSpace,
                    Expanded(
                      child: PrimaryButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Checkout coming soon')),
                          );
                        },
                        label: 'Checkout',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
