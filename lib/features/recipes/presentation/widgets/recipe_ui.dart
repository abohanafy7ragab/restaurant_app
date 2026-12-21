import 'package:flutter/material.dart';

class RecipePage extends StatelessWidget {
  const RecipePage({required this.child, super.key});
  final Widget child;
  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.all(16), children: [child]);
}

class RecipeCard extends StatelessWidget {
  const RecipeCard({required this.child, super.key});
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(top: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
    ),
    child: child,
  );
}

class RecipeLabel extends StatelessWidget {
  const RecipeLabel(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 6),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
      ),
    ),
  );
}

class RecipeInput extends StatelessWidget {
  const RecipeInput({
    required this.controller,
    required this.hint,
    this.lines = 1,
    super.key,
  });
  final TextEditingController controller;
  final String hint;
  final int lines;
  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    maxLines: lines,
    decoration: InputDecoration(
      hintText: hint,
      border: const OutlineInputBorder(),
    ),
  );
}

class RecipeImagePlaceholder extends StatelessWidget {
  const RecipeImagePlaceholder({super.key});
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Image.asset(
      'assets/images/background.jpg',
      height: 130,
      fit: BoxFit.cover,
    ),
  );
}
