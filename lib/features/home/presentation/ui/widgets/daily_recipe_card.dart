import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';
// check that this matches your file name
import 'package:restaurant_app/Core/theme/app_text_style.dart';

class DailyRecipeCard extends StatelessWidget {
  const DailyRecipeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            SizedBox(
              height: 170.h,
              width: double.infinity,
              child: Image.asset("assets/images/pasta.png", fit: BoxFit.cover),
            ),
            Positioned(
              top: 14,
              left: 14,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: Color(0xffFF9B05),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text("Daily Recipe", style: NouraStyles.f10w700White),
              ),
            ),
            Positioned(
              top: 14,
              right: 14,
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(Icons.bookmark_border_outlined, size: 24),
              ),
            ),
            Positioned(
              bottom: 14,
              right: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  color: Colors.white,
                ),
                child: Row(
                  children: [
                    Icon(Icons.star, color: Color(0xffFF9B05), size: 18),
                    8.horizontalSpace,
                    Text(
                      "4.9",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Container(
          width: double.infinity,
          color: Color(0xffFF9B05),
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pasta Primavera",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    4.verticalSpace,
                    Text.rich(
                      TextSpan(
                        text: 'by ',
                        style: NouraStyles.f8w700White,
                        children: [
                          TextSpan(
                            text: 'Nadine Hettinger',
                            style: NouraStyles.f8w700White.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.bgColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              12.horizontalSpace,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Italian', style: NouraStyles.f14w600Orange),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
