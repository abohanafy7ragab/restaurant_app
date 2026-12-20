import 'package:flutter/material.dart';
import 'package:restaurant_app/features/home/presentation/ui/widgets/category_item.dart';

class CategoryItemGrid extends StatelessWidget {
  const CategoryItemGrid({super.key});
  static const List<Map<String, String>> categories = [
    {'icon': 'assets/icons/breakfast.svg', 'label': 'Breakfast'},
    {'icon': 'assets/icons/lunch.svg', 'label': 'Lunch'},
    {'icon': 'assets/icons/dinner.svg', 'label': 'Dinner'},
    {'icon': 'assets/icons/dessert.svg', 'label': 'Dessert'},
    {'icon': 'assets/icons/westren.svg', 'label': 'Western'},
    {'icon': 'assets/icons/asian.svg', 'label': 'Asian'},
    {'icon': 'assets/icons/drink.svg', 'label': 'Drinks'},
    {'icon': 'assets/icons/meat.svg', 'label': 'Meat'},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: categories.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final item = categories[index];
        return CategoryItem(
          icon: item['icon']!,
          label: item['label']!,
          onTap: () {},
        );
      },
    );
  }
}
