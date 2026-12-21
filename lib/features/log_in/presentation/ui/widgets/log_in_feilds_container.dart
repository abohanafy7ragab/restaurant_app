import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';
import 'package:restaurant_app/Core/theme/app_text_style.dart';
import 'package:restaurant_app/features/sign_up/presentation/ui/widgets/custom_text_form_feild.dart';
import 'package:restaurant_app/features/sign_up/presentation/ui/widgets/password_text_feild.dart';

class LogInFeildsContainer extends StatefulWidget {
  const new({super.key});

  @override
  State<LogInFeildsContainer> createState() => _LogInFeildsContainerState();
}

class _LogInFeildsContainerState extends State<LogInFeildsContainer> {
  final _emailController = TextEditingController();

  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool checkValue = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343.w,
      height: 322.h,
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
            child: Text("Email".tr(), style: MahmoudStyles.f12w600Black),
          ),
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
              return null;
            },
            controller: _emailController,
          ),
          20.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text("Password".tr(), style: MahmoudStyles.f12w600Black),
          ),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Checkbox(
                value: checkValue,
                onChanged: (value) {
                  setState(() {
                  checkValue = value!;
                  });
                },
                checkColor: AppColors.bgColor,
                activeColor: AppColors.mainColorOrange,
              ),
              Text("Remember me",style: MahmoudStyles.f10w600Black,)
            ],
          ),
          20.verticalSpace,
          Text("Forgot your password?",style: MahmoudStyles.f12w600Black,)
        ],
      ),
    );
  }
}
