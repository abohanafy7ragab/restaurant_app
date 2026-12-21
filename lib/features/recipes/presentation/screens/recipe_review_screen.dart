import 'package:flutter/material.dart';

import '../models/recipe_draft.dart';
import '../widgets/recipe_ui.dart';

class RecipeReviewScreen extends StatelessWidget {
  const RecipeReviewScreen({required this.recipe, super.key});
  final RecipeDraft recipe;
  @override
  Widget build(BuildContext context) => RecipePage(
    child: Column(
      children: [
        const RecipeImagePlaceholder(),
        RecipeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const RecipeLabel('Recipe Name'),
              Text(
                recipe.nameController.text,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text('Estimated Time'),
              Text(recipe.estimatedTime),
            ],
          ),
        ),
        RecipeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const RecipeLabel('Ingredients'),
              ...recipe.ingredients.map(
                (e) => ListTile(
                  dense: true,
                  title: Text(e),
                  trailing: const Text('1 cup'),
                ),
              ),
            ],
          ),
        ),
        RecipeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const RecipeLabel('How-to'),
              ...recipe.instructions.map(
                (e) =>
                    Padding(padding: const EdgeInsets.all(4), child: Text(e)),
              ),
            ],
          ),
        ),
        RecipeCard(
          child: Wrap(
            spacing: 6,
            children: recipe.categories
                .map((e) => Chip(label: Text(e)))
                .toList(),
          ),
        ),
      ],
    ),
  );
}
