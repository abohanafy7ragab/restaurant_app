import 'package:flutter/material.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';

class CenterButton extends StatelessWidget {
  const CenterButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(color: AppColors.mainColorOrange, shape: BoxShape.circle),
            child: const Icon(Icons.add, color: Colors.white, size: 30),
          ),
        ),
      ),
    );
  }
}