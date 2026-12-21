import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/routes/app_routes.dart';
import 'package:restaurant_app/Core/theme/app_text_style.dart';
import 'package:restaurant_app/features/sign_up/presentation/ui/widgets/feilds_container.dart';
import 'package:restaurant_app/features/sign_up/presentation/ui/widgets/register_container.dart';

class SignUpScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Form(
        key: key,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              "assets/images/background.jpg",
              width: 375.w,
              height: 812.h,
              fit: BoxFit.cover,
            ),
            Container(color: const Color(0xFF0D0D0D).withValues(alpha: 0.8)),
            SafeArea(
              bottom: true,
              child: Column(
                children: [
                  64.verticalSpace,
                  Text(
                    "Register your account".tr(),
                    style: MahmoudStyles.f24w700White,
                  ),
                  36.verticalSpace,
                  FeildsContainer(),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              child: RegisterContainer(
                onTap: () {
                  if (key.currentState!.validate()) {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.personalizationOneScreen,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
