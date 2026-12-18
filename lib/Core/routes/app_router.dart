import 'package:flutter/material.dart';
import 'package:restaurant_app/Core/routes/app_routes.dart';
import 'package:restaurant_app/features/bottom_nav_bar/presentation/bottom_nav_bar_screen.dart';

class AppRouter {
  static Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.bottomNavBarScreen:
        return MaterialPageRoute(
          builder: (_) {
            return BottomNavBarScreen();
          },
        );
    }
    return null;
  }
}
