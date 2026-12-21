import 'package:flutter/material.dart';

import '../models/recipe_draft.dart';
import '../widgets/recipe_ui.dart';

class RecipeIngredientsScreen extends StatefulWidget {
  const RecipeIngredientsScreen({required this.recipe, super.key});
  final RecipeDraft recipe;
  @override
  State<RecipeIngredientsScreen> createState() =>
      _RecipeIngredientsScreenState();
}

class _RecipeIngredientsScreenState extends State<RecipeIngredientsScreen> {
  final _ingredient = TextEditingController();
  final _instruction = TextEditingController();
  @override
  void dispose() {
    _ingredient.dispose();
    _instruction.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RecipePage(
    child: Column(
      children: [
        const RecipeImagePlaceholder(),
        RecipeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const RecipeLabel('Ingredients'),
              RecipeInput(controller: _ingredient, hint: 'Enter an ingredient'),
              TextButton(
                onPressed: () {
                  if (_ingredient.text.trim().isNotEmpty)
                    setState(() {
                      widget.recipe.ingredients.add(_ingredient.text.trim());
                      _ingredient.clear();
                    });
                },
                child: const Text('+ Add new ingredients'),
              ),
              ...widget.recipe.ingredients.map(
                (item) => ListTile(
                  dense: true,
                  title: Text(item),
                  trailing: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () =>
                        setState(() => widget.recipe.ingredients.remove(item)),
                  ),
                ),
              ),
              const Divider(),
              const RecipeLabel('How-to'),
              RecipeInput(controller: _instruction, hint: 'Enter instructions'),
              TextButton(
                onPressed: () {
                  if (_instruction.text.trim().isNotEmpty)
                    setState(() {
                      widget.recipe.instructions.add(_instruction.text.trim());
                      _instruction.clear();
                    });
                },
                child: const Text('+ Add new instructions'),
              ),
              ...widget.recipe.instructions.map((item) => Text('• $item')),
            ],
          ),
        ),
      ],
    ),
  );
}
