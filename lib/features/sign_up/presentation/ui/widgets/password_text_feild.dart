import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';

class PasswordTextFeild extends StatefulWidget {
  final String? hint; 
  final String? Function(String?)? validate;
  final TextEditingController controller;
  new({
  super.key,
  required this.hint,
  required this.validate,
  required this.controller
  });

  @override
  State<PasswordTextFeild> createState() => _PasswordTextFeildState();
}

class _PasswordTextFeildState extends State<PasswordTextFeild> {
  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54.h,
      child: TextFormField(
        onTapOutside: (event) {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        decoration: InputDecoration(
          hintText: widget.hint,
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
          suffixIcon: IconButton(
          onPressed:() {
            setState(() {
              isObscure = !isObscure;
            });
          }, 
          icon: isObscure ? Icon(Icons.visibility_off) : Icon(Icons.visibility),
          ),
          
        ),
        validator: widget.validate,
        controller:widget.controller ,
        obscureText:isObscure ,
      ),
    );
  }
}