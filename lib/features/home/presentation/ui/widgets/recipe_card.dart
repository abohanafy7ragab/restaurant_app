import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_text_style.dart';

class RecipeCard extends StatelessWidget {
  final String image;
  final String title;
  final String rating;
  final String reviews;
  final String chef;
  final void Function()? onTap;

  const RecipeCard({
    super.key,
    required this.image,
    required this.title,
    required this.rating,
    required this.reviews,
    required this.chef,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 120.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6.r),
              child: Image.asset(
                image,
                width: 120.w,
                height: 120.w,
                fit: BoxFit.cover,
                cacheWidth: (120.w * MediaQuery.devicePixelRatioOf(context))
                    .round(),
              ),
            ),
            8.verticalSpace,
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: NouraStyles.f12w600Black,
            ),
            8.verticalSpace,
            Row(
              children: [
                Icon(Icons.star, color: const Color(0xffFACC3F), size: 12.r),
                4.horizontalSpace,
                Text(
                  "$rating | $reviews Reviews",
                  style: NouraStyles.f8w500GrayAB.copyWith(
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
            6.verticalSpace,
            Row(
              children: [
                Icon(
                  Icons.verified,
                  color: const Color(0xff5B8FDB),
                  size: 12.r,
                ),
                4.horizontalSpace,
                Expanded(
                  child: Text(
                    chef,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: NouraStyles.f8w500Black.copyWith(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
