import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:e_commerce_app/presentation/widgets/primary_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/product.dart';

class WishlistProductCard extends StatelessWidget {
  const WishlistProductCard({
    super.key,
    required this.product,
    this.isFavorite = false,
    this.onFavoritePressed,
    this.onTap,
    required this.onAddToCart,
    required this.onRemove,
  });

  final Product product;
  final bool isFavorite;
  final VoidCallback? onFavoritePressed;
  final VoidCallback? onTap;
  final VoidCallback onAddToCart;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: UIColor.brand.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 19.h, horizontal: 21.w),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: CachedNetworkImage(
                  imageUrl: product.image,
                  width: 70.w,
                  height: 70.h,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(0, 12, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: PrimaryText(
                            product.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        InkWell(
                          onTap: onFavoritePressed,
                          borderRadius: BorderRadius.circular(8),
                          child: Padding(
                            padding: EdgeInsets.only(left: 12),
                            child: Icon(
                              isFavorite ? Icons.favorite : Icons
                                  .favorite_border,
                              color: isFavorite ? UIColor.favorite : UIColor
                                  .unFavorite,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),
                    8.verticalSpace,
                    PrimaryText(
                      '\$${product.price.toStringAsFixed(2)}',
                      color: UIColor.brand.withValues(alpha: 0.75),
                    ),
                    8.verticalSpace,
                    SizedBox(
                      height: 36.h,
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: onAddToCart,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: UIColor.textPrimary,
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: UIColor.border),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                          textStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                        ),
                        child: const PrimaryText('Add to cart'),
                      ),
                    ),
                  ],


                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
