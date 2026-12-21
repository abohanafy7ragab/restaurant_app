import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/routes/app_routes.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';
import 'package:restaurant_app/Core/theme/app_text_style.dart';
import 'package:restaurant_app/Core/widgets/app_button.dart';

class LogInContainer extends StatelessWidget {
  final VoidCallback onTap;
  const new({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 375.w,
      height: 174.h,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
        color: AppColors.bgColor,
      ),
      child: Column(
        children: [
          30.verticalSpace,
          AppButton(text: "Login", onTap: onTap),
          22.verticalSpace,
          Row(
            children: [
              Expanded(child: Divider(color: AppColors.gray83, thickness: 1)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  'Or'.tr(),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Expanded(child: Divider(color: AppColors.gray83, thickness: 1)),
            ],
          ),
          12.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don’t have an account? ".tr(),
                style: MahmoudStyles.f14w600Black,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.signUPScreen);
                },
                child: Text(
                  "Register".tr(),
                  style: MahmoudStyles.f14w600Orange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
