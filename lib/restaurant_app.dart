import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/routes/app_router.dart';
import 'package:restaurant_app/Core/routes/app_routes.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';

class RestaurantApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    const appWeight = FontWeight.w600;
    const style = TextStyle(fontWeight: appWeight);
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.bgColor,
          fontFamily: 'Montserrat',
          textTheme:  const TextTheme(
            displayLarge: style,
            displayMedium: style,
            displaySmall: style,
            headlineLarge: style,
            headlineMedium: style,
            headlineSmall: style,
            titleLarge: style,
            titleMedium: style,
            titleSmall: style,
            bodyLarge: style,
            bodyMedium: style,
            bodySmall: style,
            labelLarge: style,
            labelMedium: style,
            labelSmall: style,
          ),
        ),
        initialRoute: AppRoutes.signUPScreen,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ));
  }
}