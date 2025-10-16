import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/product.dart';
import '../theme/uicolor.dart';
import 'primary_text.dart';

class BasketItemCard extends StatelessWidget {
  const BasketItemCard({
    super.key,
    required this.product,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    this.onRemoveAll,
  });

  final Product product;
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback? onRemoveAll;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColor.background,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: CachedNetworkImage(
              imageUrl: product.image,
              width: 70.w,
              height: 70.w,
              fit: BoxFit.fill,
            ),
          ),
          16.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PrimaryText(
                  product.title,
                  size: 16,
                  weight: FontWeight.w700,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 10.h),
                _QuantityStepper(
                  quantity: quantity,
                  onIncrease: onIncrease,
                  onDecrease: onDecrease,
                ),
              ],
            ),
          ),
          16.horizontalSpace,
          PrimaryText(
            (product.price * quantity).toStringAsFixed(2),
            size: 18,
          ),
        ],
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });

  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: UIColor.border),
        color: Colors.white,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepIconButton(
            icon: Icons.remove_circle_outline,
            onPressed: onDecrease,
          ),
          Container(width: 1, height: double.infinity, color: UIColor.border),
          SizedBox(
            width: 44.w,
            child: Center(child: PrimaryText('$quantity', size: 14.sp)),
          ),
          Container(width: 1, height: double.infinity, color: UIColor.border),
          _StepIconButton(
            icon: Icons.add_circle_outline,
            onPressed: onIncrease,
          ),
        ],
      ),
    );
  }
}

class _StepIconButton extends StatelessWidget {
  const _StepIconButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44.w,
      height: 36.h,
      child: InkWell(
        onTap: onPressed,
        child: Center(
          child: Icon(
            icon,
            size: 20.sp,
            color: UIColor.brand.withValues(alpha: 0.75),
          ),
        ),
      ),
    );
  }
}

