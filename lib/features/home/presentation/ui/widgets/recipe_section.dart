import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_text_style.dart';
import 'package:restaurant_app/features/home/presentation/ui/widgets/recipe_card.dart';

class RecipeSection extends StatelessWidget {
  final String title;
  final List<RecipeCard> recipes;

  const RecipeSection({super.key, required this.title, required this.recipes});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: NouraStyles.f14w600Black),
              Text("See More", style: NouraStyles.f12w700Orange),
            ],
          ),
        ),
        12.verticalSpace,
        SizedBox(
          height: 220.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: recipes.length,
            separatorBuilder: (context, index) => 12.horizontalSpace,
            itemBuilder: (context, index) => recipes[index],
          ),
        ),
      ],
    );
  }
}
