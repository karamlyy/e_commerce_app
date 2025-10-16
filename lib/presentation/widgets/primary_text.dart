import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryText extends StatelessWidget {
  const PrimaryText(
    this.text, {
    super.key,
    this.size,
    this.weight = FontWeight.w600,
    this.color,
    this.align,
    this.decoration,
    this.maxLines,
    this.overflow,
    this.fontStyle,
    this.letterSpacing,
    this.height,
  });

  final String? text;
  final double? size;
  final FontWeight? weight;
  final Color? color;
  final TextAlign? align;
  final TextDecoration? decoration;
  final int? maxLines;
  final TextOverflow? overflow;
  final FontStyle? fontStyle;
  final double? letterSpacing;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        fontSize: size?.sp ?? 16.sp,
        fontWeight: weight,
        height: height,
        color: color ?? UIColor.brand,
        letterSpacing: letterSpacing ?? 0.1,
        decoration: decoration,
        fontStyle: fontStyle ?? FontStyle.normal,
      ),
    );
  }
}

