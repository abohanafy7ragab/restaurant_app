import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';
import 'package:restaurant_app/features/bottom_nav_bar/presentation/widgets/center_bottom.dart';
import 'package:restaurant_app/features/bottom_nav_bar/presentation/widgets/nav_item.dart';
import 'package:restaurant_app/features/home/presentation/home_screen.dart';

class BottomNavBarScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int _index = 0;

  void _select(int i) => setState(() => _index = i);

  final List<Widget> _pages = const [
    HomeScreen(), //  screens
    Center(child: Text('Explore')),
    Center(child: Text('Add')),
    Center(child: Text('Orders')),
    Center(child: Text('Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        /// don't change indexedStack
        index: _index,
        children: _pages,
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
