import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';

class CustomTextFormFeild extends StatelessWidget {
  final String? hint; 
  final String? Function(String?)? validate;
  final TextEditingController controller;
  const new({
  super.key,
  required this.hint,
  required this.validate,
  required this.controller
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54.h,
      child: TextFormField(
        onTapOutside: (event) {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        decoration: InputDecoration(
          hintText: hint,
          fillColor: AppColors.bgColor,
          filled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: AppColors.gray83)
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: AppColors.mainColorOrange)
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: Colors.red)
          ),
        ),
        validator: validate,
        controller:controller ,
      ),
    );
  }
}