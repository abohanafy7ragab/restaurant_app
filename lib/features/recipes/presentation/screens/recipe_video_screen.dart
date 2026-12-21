import 'package:flutter/material.dart';

import '../models/recipe_draft.dart';
import '../widgets/recipe_ui.dart';

class RecipeVideoScreen extends StatelessWidget {
  const RecipeVideoScreen({required this.recipe, super.key});
  final RecipeDraft recipe;
  @override
  Widget build(BuildContext context) => RecipePage(
    child: Column(
      children: [
        const RecipeImagePlaceholder(),
        RecipeCard(
          child: Column(
            children: [
              const RecipeLabel('Video (Optional)'),
              Container(
                height: 190,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.videocam_outlined),
                    Text('Upload Video'),
                    Text('(Your video size limit is 1 GB)'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
