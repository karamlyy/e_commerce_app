import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.onPressed, required this.label, this.loading = false});

  final VoidCallback? onPressed;
  final String label;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: UIColor.brand,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFFF6F6F6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          elevation: 0,
        ),
        child: loading
            ? CircularProgressIndicator(strokeWidth: 2, color: Colors.white)
            : AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 150),
                style: TextStyle(
                  color: onPressed == null ? const Color(0xFF363939) : UIColor.textWhite,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                child: Text(label),
              ),
      ),
    );
  }
}


