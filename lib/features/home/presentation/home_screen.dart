import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_text_style.dart';
import 'package:restaurant_app/features/home/presentation/ui/widgets/category_item_grid.dart';
import 'package:restaurant_app/features/home/presentation/ui/widgets/daily_recipe_card.dart';
import 'package:restaurant_app/features/home/presentation/ui/widgets/recipe_card.dart';
import 'package:restaurant_app/features/home/presentation/ui/widgets/recipe_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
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
                        backgroundImage: AssetImage(
                          "assets/images/profile.png",
                        ),
                      ),
                      8.horizontalSpace,
                      Text("Hello, Cindy", style: NouraStyles.f16w600Black),
                    ],
                  ),
                  Icon(
                    Icons.notifications,
                    color: Color(0xff666666),
                    size: 30.r,
                  ),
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
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(30.r),
                  ),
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
                    16.verticalSpace,

                    const RecipeSection(
                      title: "Easy & Simple Recipe",
                      recipes: [
                        RecipeCard(
                          image: "assets/images/egg.png",
                          title: "Scrambled\nEgg",
                          rating: "4.9",
                          reviews: "5k",
                          chef: "Gordon Ramsay",
                        ),
                        RecipeCard(
                          image: "assets/images/sandwich.png",
                          title: "Grilled Cheese Sandwich",
                          rating: "4.9",
                          reviews: "4k",
                          chef: "Alain Ducasse",
                        ),
                        RecipeCard(
                          image: "assets/images/garlic_pasta.png",
                          title: "Pasta with Garlic and Olive Oil",
                          rating: "4.8",
                          reviews: "3.5k",
                          chef: "Yannick Alléno",
                        ),
                      ],
                    ),
                    Container(height: 8.h, color: const Color(0xffF0F0F0)),
                    16.verticalSpace,
                    const RecipeSection(
                      title: "Indonesian Food",
                      recipes: [
                        RecipeCard(
                          image: "assets/images/nasi_goreng.png",
                          title: "Nasi Goreng Rendang",
                          rating: "5",
                          reviews: "7k",
                          chef: "William Wongso",
                        ),
                        RecipeCard(
                          image: "assets/images/coto.png",
                          title: "Coto Makassar",
                          rating: "4.9",
                          reviews: "1k",
                          chef: "Arnold Poernomo",
                        ),
                        RecipeCard(
                          image: "assets/images/nasi_goreng.png",
                          title: "Ayam Betutu",
                          rating: "4.9",
                          reviews: "2k",
                          chef: "Juna Rorimpandey",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
