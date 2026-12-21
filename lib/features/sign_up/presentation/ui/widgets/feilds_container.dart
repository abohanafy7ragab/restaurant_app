import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';
import 'package:restaurant_app/Core/theme/app_text_style.dart';
import 'package:restaurant_app/features/sign_up/presentation/ui/widgets/custom_text_form_feild.dart';
import 'package:restaurant_app/features/sign_up/presentation/ui/widgets/password_text_feild.dart';

class FeildsContainer extends StatefulWidget {
  new({super.key});

  @override
  State<FeildsContainer> createState() => _FeildsContainerState();
}

class _FeildsContainerState extends State<FeildsContainer> {
  final _fullNameController = TextEditingController();

  final _emailController = TextEditingController();

  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343.w,
      height: 404.h,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.r),
        color: AppColors.bgColor,
      ),
      child: Column(
        children: [
          24.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text("Full Name".tr(), style: MahmoudStyles.f12w600Black)),
          8.verticalSpace,
          CustomTextFormFeild(
            hint: "Enter your full name".tr(),
            validate: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your full name';
              }

              final name = value.trim();

              if (!RegExp(r"^[a-zA-Z\s'\-]+$").hasMatch(name)) {
                return 'Name must contain letters only';
              }

              if (name.length > 50) {
                return 'Name is too long';
              }

              return null;
            },
            controller: _fullNameController,
          ),
          20.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text("Email".tr(), style: MahmoudStyles.f12w600Black)),
          8.verticalSpace,
          CustomTextFormFeild(
            hint: "Enter your email".tr(),
            validate: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your email';
              }

              final email = value.trim();

              if (!email.contains('@')) {
                return 'Email must contain @';
              }

              if (!email.contains('.')) {
                return 'Email must contain a dot (.)';
              }

              final emailRegex = RegExp(
                r'^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9\-]+(\.[a-zA-Z0-9\-]+)*\.[a-zA-Z]{2,}$',
              );

              if (!emailRegex.hasMatch(email)) {
                return 'Please enter a valid email';
              }

              return null;
            },
            controller: _emailController,
          ),
          20.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text("Password".tr(), style: MahmoudStyles.f12w600Black)),
          8.verticalSpace,
          PasswordTextFeild(
            hint: "Password".tr(),
            validate: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }

              if (value.length < 8) {
                return 'Password must be at least 8 characters';
              }
              return null;
            },
            controller: _passwordController,
          ),
          20.verticalSpace,
          Text(
            "By registering, you agree with our".tr(),
            style: MahmoudStyles.f12w600Black,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Terms & Conditions", style: MahmoudStyles.f12w700Orange),
              Text(" and ", style: MahmoudStyles.f12w600Black),
              Text("Privacy Policy", style: MahmoudStyles.f12w700Orange),
            ],
          ),
        ],
      ),
    );
  }
}
