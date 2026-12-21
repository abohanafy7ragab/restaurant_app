import 'package:flutter/material.dart';
import 'package:restaurant_app/Core/routes/app_routes.dart';
import 'package:restaurant_app/features/bottom_nav_bar/presentation/bottom_nav_bar_screen.dart';
import 'package:restaurant_app/features/sign_up/presentation/ui/sign_up_screen.dart';

class AppRouter {
  static Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.bottomNavBarScreen:
        return MaterialPageRoute(
          builder: (_) {
            return BottomNavBarScreen();
          },
        );
      case AppRoutes.signUPScreen:
        return MaterialPageRoute(
          builder: (_) {
            return SignUpScreen();
          },
        );
    }
    return null;
  }
}
