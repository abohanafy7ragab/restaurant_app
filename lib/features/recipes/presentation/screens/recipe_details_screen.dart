import 'package:flutter/material.dart';

import '../models/recipe_draft.dart';
import '../widgets/recipe_ui.dart';

class RecipeDetailsScreen extends StatelessWidget {
  const RecipeDetailsScreen({required this.recipe, super.key});
  final RecipeDraft recipe;
  @override
  Widget build(BuildContext context) => RecipePage(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const RecipeImagePlaceholder(),
        const SizedBox(height: 12),
        RecipeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const RecipeLabel('Recipe Name'),
              RecipeInput(
                controller: recipe.nameController,
                hint: 'Enter recipe name',
              ),
              const RecipeLabel('Description (Optional)'),
              RecipeInput(
                controller: recipe.descriptionController,
                hint: 'Enter the detail of your recipe',
                lines: 3,
              ),
              const RecipeLabel('Estimated Time'),
              DropdownButtonFormField<String>(
                value: recipe.estimatedTime,
                items: ['15 Minutes', '30 Minutes', '45 Minutes', '1 Hour']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) {
                  recipe.estimatedTime = v ?? recipe.estimatedTime;
                },
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
