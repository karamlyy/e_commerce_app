import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/presentation/widgets/primary_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/di/service_locator.dart';
import '../../../data/repositories/product_repository.dart';
import '../../../models/product.dart';
import '../../bloc/cart/cart_bloc.dart';
import '../../bloc/wishlist/wishlist_bloc.dart';
import '../../theme/uicolor.dart';
import '../../widgets/primary_button.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Product>(
      future: serviceLocator<ProductRepository>().getProduct(productId),
      builder: (BuildContext context, AsyncSnapshot<Product> snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final Product product = snapshot.data!;
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      BlocBuilder<WishlistBloc, WishlistState>(
                        builder: (BuildContext context, WishlistState state) {
                          final bool isFav = state.items.any(
                            (Product p) => p.id == product.id,
                          );
                          return InkWell(
                            borderRadius: BorderRadius.circular(24),
                            onTap: () {
                              final WishlistBloc bloc = context
                                  .read<WishlistBloc>();
                              if (isFav) {
                                bloc.add(WishlistItemRemoved(product));
                              } else {
                                bloc.add(WishlistItemAdded(product));
                              }
                            },
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav
                                  ? UIColor.favorite
                                  : UIColor.iconMuted,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: CachedNetworkImage(
                    imageUrl: product.image,
                    fit: BoxFit.fill,

                  ),
                ),
                Expanded(
                  flex: 2,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(24.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PrimaryText(
                          product.title,
                          size: 24,
                          color: UIColor.brand.withValues(alpha: 0.75),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        8.verticalSpace,
                        PrimaryText(
                          product.category,
                          color: UIColor.brand.withValues(alpha: 0.5),
                          size: 14,
                        ),
                        8.verticalSpace,
                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: UIColor.brand,
                            ),
                            PrimaryText(
                              product.rating.rate.toStringAsFixed(2),
                              size: 14,
                            ),
                            4.horizontalSpace,
                            PrimaryText(
                              '${product.rating.count} Reviews',
                              color: UIColor.textGray,
                              size: 14,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  color: const Color(0xFFFFE8B2),
                  padding: EdgeInsets.all(24.r),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const PrimaryText('Price'),
                          PrimaryText(
                            '\$${product.price.toStringAsFixed(2)}',
                            size: 22,
                          )
                        ],
                      ),
                      24.horizontalSpace,
                      Expanded(
                        child: PrimaryButton(
                          onPressed: () => context.read<CartBloc>().add(
                            CartItemAdded(product),
                          ),
                          label: 'Add to cart',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
