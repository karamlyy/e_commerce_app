import 'package:e_commerce_app/presentation/routes/app_router.dart';
import 'package:e_commerce_app/presentation/theme/uicolor.dart';
import 'package:e_commerce_app/presentation/widgets/primary_button.dart';
import 'package:e_commerce_app/presentation/widgets/primary_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class WelcomeBody extends StatelessWidget {
  const WelcomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset('assets/images/welcome.png', fit: BoxFit.cover),
        ),

        Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                200.verticalSpace,
                SvgPicture.asset(
                  'assets/icons/logo.svg',
                  width: 64.w,
                  height: 64.h,
                ),
                17.verticalSpace,
                PrimaryText('Fake Store', size: 28, color: UIColor.brand),
                40.verticalSpace,
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton(
                    label: 'Login',
                    onPressed: () => context.push(AppRouter.login),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
