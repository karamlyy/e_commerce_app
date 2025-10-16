import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:e_commerce_app/presentation/widgets/primary_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/product.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.isFavorite = false,
    this.onFavoritePressed,
    this.onTap,
  });

  final Product product;
  final bool isFavorite;
  final VoidCallback? onFavoritePressed;
  final VoidCallback? onTap;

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
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 21.w),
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
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? UIColor.favorite : UIColor
                                .unFavorite,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                  4.verticalSpace,
                  PrimaryText(
                    product.category,
                    size: 12,
                    color: UIColor.brand.withValues(alpha: 0.5),
                  ),
                  12.verticalSpace,
                  Row(
                    children: [
                      Icon(Icons.star_rounded, size: 20, color: UIColor.brand),
                      6.horizontalSpace,
                      PrimaryText(
                        product.rating.rate.toStringAsFixed(2),
                        size: 12,
                      ),
                    ],
                  ),
                  12.verticalSpace,
                  PrimaryText(
                    '\$${product.price.toStringAsFixed(2)}',
                    color: UIColor.brand.withValues(alpha: 0.75),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

