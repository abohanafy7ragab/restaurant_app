import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';
import 'package:restaurant_app/features/bottom_nav_bar/presentation/widgets/center_bottom.dart';
import 'package:restaurant_app/features/bottom_nav_bar/presentation/widgets/nav_item.dart';
import 'package:restaurant_app/features/recipes/presentation/create_recipe_flow.dart';

class BottomNavBarScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int _index = 0;

  void _select(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const Center(child: Text('Home')),
      const Center(child: Text('Explore')),
      CreateRecipeFlow(onFinish: () => _select(0)),
      const Center(child: Text('Orders')),
      const Center(child: Text('Profile')),
    ];
    return Scaffold(
      body: IndexedStack(
        /// don't change indexedStack
        index: _index,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.bgColor,
          border: Border(top: BorderSide(color: Color(0xFFDDDDDD), width: 1.5)),
        ),
        child: SafeArea(
          child: SizedBox(
            height: 70.h,
            child: Row(
              children: [
                NavItem(
                  icon: Icons.home,
                  selected: _index == 0,
                  onTap: () => _select(0),
                ),
                NavItem(
                  icon: Icons.explore,
                  selected: _index == 1,
                  onTap: () => _select(1),
                ),
                CenterButton(onTap: () => _select(2)),
                NavItem(
                  icon: Icons.receipt_long,
                  selected: _index == 3,
                  onTap: () => _select(3),
                ),
                NavItem(
                  icon: Icons.person,
                  selected: _index == 4,
                  onTap: () => _select(4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
