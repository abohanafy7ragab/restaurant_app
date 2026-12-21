import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';
import 'package:restaurant_app/Core/theme/app_text_style.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  const new({
    super.key,
    required this.text,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(23.r),
          color: AppColors.mainColorOrange,
        ),
        child: Center(child: Text(text, style: MahmoudStyles.f16w700White)),
      ),
    );
  }
}
