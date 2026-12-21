import 'package:easy_localization/easy_localization.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:restaurant_app/Core/theme/app_colors.dart';
import 'package:restaurant_app/Core/theme/app_text_style.dart';
import 'package:restaurant_app/Core/widgets/app_button.dart';
import 'package:restaurant_app/features/personalization/presentation/ui/widgets/search_feild.dart';

class PersonalizationScreenOne extends StatefulWidget {
  const new({super.key});

  @override
  State<PersonalizationScreenOne> createState() =>
      _PersonalizationScreenOneState();
}

class _PersonalizationScreenOneState extends State<PersonalizationScreenOne> {
  int activeStep = 0;
  static const cuisines = [
    'CHINESE',
    'MEXICAN',
    'JAPANESE',
    'FRENCH',
    'THAI',
    'AMERICAN',
    'GREEK',
    'MEDITERRANEAN',
  ];
  static const deitary = [
    'VEGETARIAN',
    'VEGAN',
    'GLUTEN-FREE',
    'DAIRY-FREE',
    'NUT-FREE',
    'LOW CARB',
    'HALAL',
    'KOSHER',
  ];
  static const ingredients = [
    'CHICKEN',
    'FISH',
    'BEEF',
    'TOFU',
    'TEMPE',
    'AVOCADO',
    'MUSHROOMS',
    'TOMATOES',
  ];
  late List<List<String>> overall = [cuisines, deitary, ingredients];
  List<String> descriptions = [
    "Cuisine Type:",
    "Dietary Restrictions:",
    "Favorite Ingredient:",
  ];
  final Set<String> selected = {};
  final Set<String> selected1 = {};
  final Set<String> selected2 = {};
  List<Set<String>> overallSelected = [{}, {}, {}];
  bool check() {
    return activeStep == 2 && overallSelected[2].isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        bottom: true,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0.w),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                children: [
                  35.verticalSpace,
                  Row(
                    children: [
                      if (activeStep > 0) ...[
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              activeStep--;
                            });
                          },
                          child: Container(
                            width: 44.w,
                            height: 44.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                width: 2,
                                color: AppColors.black,
                              ),
                            ),
                            child: Center(child: Icon(Icons.arrow_back)),
                          ),
                        ),
                        12.horizontalSpace,
                      ],
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Personalized Feed".tr(),
                          style: MahmoudStyles.f16w700Black,
                        ),
                      ),
                    ],
                  ),
                  35.verticalSpace,
                  EasyStepper(
                    activeStep: activeStep,
                    stepRadius: 6.r,
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    showLoadingAnimation: false,
                    stepBorderRadius: 20,
                    finishedStepBackgroundColor:check()?AppColors.green : AppColors.mainColorOrange,
                    activeStepBackgroundColor:check()?AppColors.green : AppColors.mainColorOrange,
                    finishedStepTextColor:check() ?AppColors.green: AppColors.mainColorOrange,
                    activeStepTextColor:check() ? AppColors.green: AppColors.mainColorOrange,
                    // titleTextStyle: TextStyle(fontSize: 10.sp,fontWeight: FontWeight(700)),
                    lineStyle: LineStyle(
                      lineLength: 64,
                      lineType: LineType.normal,
                      lineThickness: 3,
                      unreachedLineType: LineType.normal,
                      defaultLineColor: AppColors.grayE3,
                      finishedLineColor:check()?AppColors.green : AppColors.mainColorOrange,
                    ),
                    steps: const [
                      EasyStep(
                        icon: Icon(Icons.radio_button_checked),
                        title: "Cuisine",
                      ),
                      EasyStep(
                        icon: Icon(Icons.radio_button_checked),
                        title: "Dietary",
                      ),
                      EasyStep(
                        icon: Icon(Icons.radio_button_checked),
                        title: "Ingredient",
                      ),
                    ],
                    // onStepReached: (index) =>
                    //     setState(() => activeStep = index),
                  ),
                  24.verticalSpace,
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      descriptions[activeStep].tr(),
                      style: MahmoudStyles.f16w700Orange,
                    ),
                  ),
                  17.verticalSpace,
                  SearchFeild(),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Most Popular".tr(),
                      style: MahmoudStyles.f12w600Gray83,
                    ),
                  ),
                  12.verticalSpace,
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: cuisines.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 24.w,
                      mainAxisSpacing: 24.h,
                      mainAxisExtent: 46.h,
                    ),
                    itemBuilder: (context, index) {
                      final item = overall[activeStep][index].tr();
                      final isSelected = overallSelected[activeStep].contains(
                        item,
                      );

                      return GestureDetector(
                        onTap: () => setState(() {
                          isSelected
                              ? overallSelected[activeStep].remove(item)
                              : overallSelected[activeStep].add(item);
                        }),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFFF9B05)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.mainColorOrange
                                  : Color(0xFFC1C1C1),
                              width: 2,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                              if (isSelected) ...[
                                10.horizontalSpace,
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                  size: 18.sp,
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    if (activeStep == 2) ...[
                      AppButton(
                        text: "Start Recipe Exploring!".tr(),
                        onTap: () {
                          if (check()) {
                            
                          }
                        },
                      ),
                    ] else ...[
                      AppButton(
                        text: "Next".tr(),
                        onTap: () {
                          if (overallSelected[activeStep].isNotEmpty) {
                          setState(() {
                            activeStep++;
                          });
                          }
                        },
                      ),
                      12.verticalSpace,
                      Container(
                        height: 46.h,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.grayAB),
                          borderRadius: BorderRadius.circular(23.r),
                          color: AppColors.bgColor,
                        ),
                        child: Center(
                          child: Text(
                            "Skip".tr(),
                            style: MahmoudStyles.f17w700GrayAB,
                          ),
                        ),
                      ),
                    ],
                    16.verticalSpace,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
