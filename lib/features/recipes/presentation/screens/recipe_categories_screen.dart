import 'package:flutter/material.dart';

import '../models/recipe_draft.dart';
import '../widgets/recipe_ui.dart';

class RecipeCategoriesScreen extends StatefulWidget {
  const RecipeCategoriesScreen({required this.recipe, super.key});
  final RecipeDraft recipe;
  @override
  State<RecipeCategoriesScreen> createState() => _RecipeCategoriesScreenState();
}

class _RecipeCategoriesScreenState extends State<RecipeCategoriesScreen> {
  static const groups = [
    'Cuisine Types',
    'Meal Types',
    'Diet Preferences',
    'Cooking Method',
    'Occasions',
    'Ingredients',
    'Skill Level',
  ];
  static const options = [
    'Asian',
    'Japanese',
    'Noodle',
    'Oriental',
    'Ramen',
    'Chicken',
    'Beginner',
    'Vegetarian',
    'Breakfast',
    'Dinner',
  ];
  @override
  Widget build(BuildContext context) => RecipePage(
    child: Column(
      children: [
        const RecipeImagePlaceholder(),
        RecipeCard(
          child: Column(
            children: groups
                .map(
                  (group) => ListTile(
                    title: Text(group),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _select(group),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    ),
  );
  void _select(String group) => showModalBottomSheet<void>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, refresh) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(title: Text(group)),
            ...options.map(
              (item) => CheckboxListTile(
                title: Text(item),
                value: widget.recipe.categories.contains(item),
                onChanged: (checked) {
                  setState(() {
                    if (checked == true) {
                      widget.recipe.categories.add(item);
                    } else {
                      widget.recipe.categories.remove(item);
                    }
                  });
                  refresh(() {});
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
