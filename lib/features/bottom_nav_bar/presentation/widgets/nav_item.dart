import 'package:flutter/material.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';

class NavItem extends StatelessWidget {
  const NavItem({required this.icon, required this.selected, required this.onTap});

  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: selected ? AppColors.mainColorOrange : AppColors.gray),
            const SizedBox(height: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 3,
              width: 48,
              color: selected ? AppColors.mainColorOrange : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}
