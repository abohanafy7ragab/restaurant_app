import 'package:flutter/material.dart';

/// Values entered by the user while moving through the recipe UI.
class RecipeDraft {
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final ingredients = <String>[];
  final instructions = <String>[];
  final categories = <String>{};
  String estimatedTime = '45 Minutes';

  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
  }
}
