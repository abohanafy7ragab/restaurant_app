import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/features/home/presentation/ui/widgets/category_item_grid.dart';
import 'package:restaurant_app/features/home/presentation/ui/widgets/daily_recipe_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30.r,
                      backgroundImage: AssetImage("assets/images/profile.png"),
                    ),
                    8.horizontalSpace,
                    Text(
                      "Hello, Cindy",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Icon(Icons.notifications, color: Color(0xff666666), size: 30.r),
              ],
            ),
          ),
          DailyRecipeCard(),

          Container(
            color: const Color(0xffFF9B05),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
              ),
              child: Column(
                children: [
                  12.verticalSpace,

                  // The little handle
                  Container(
                    width: 60.w,
                    height: 5.h,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),

                  24.verticalSpace,
                  const CategoryItemGrid(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
