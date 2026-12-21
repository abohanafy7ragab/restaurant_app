import 'package:flutter/material.dart';

import 'models/recipe_draft.dart';
import 'widgets/recipe_step_indicator.dart';
import 'screens/recipe_categories_screen.dart';
import 'screens/recipe_details_screen.dart';
import 'screens/recipe_ingredients_screen.dart';
import 'screens/recipe_review_screen.dart';
import 'screens/recipe_video_screen.dart';

class CreateRecipeFlow extends StatefulWidget {
  const CreateRecipeFlow({required this.onFinish, super.key});
  final VoidCallback onFinish;

  @override
  State<CreateRecipeFlow> createState() => _CreateRecipeFlowState();
}

class _CreateRecipeFlowState extends State<CreateRecipeFlow> {
  final _recipe = RecipeDraft();
  int _step = 0;

  void _next() {
    if (_step < 4) setState(() => _step++);
  }

  void _back() {
    if (_step > 0) setState(() => _step--);
  }

  @override
  void dispose() {
    _recipe.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      RecipeDetailsScreen(recipe: _recipe),
      RecipeIngredientsScreen(recipe: _recipe),
      RecipeVideoScreen(recipe: _recipe),
      RecipeCategoriesScreen(recipe: _recipe),
      RecipeReviewScreen(recipe: _recipe),
    ];

    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: _step == 0
            ? null
            : IconButton(
                onPressed: _back,
                icon: const Icon(Icons.arrow_back_ios_new, size: 18),
              ),
        title: Text(_step == 4 ? 'Review' : 'Create New Recipe'),
      ),
      body: Column(
        children: [
          RecipeStepIndicator(step: _step),
          Expanded(child: screens[_step]),
        ],
      ),
      persistentFooterButtons: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _step == 4 ? widget.onFinish : _next,
            child: Text(_step == 4 ? 'Finish' : 'Continue'),
          ),
        ),
      ],
    );
  }
}
