import 'package:evently/core/config/theme/app_colors.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

void configureEasyLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.circle
    ..maskType = EasyLoadingMaskType.none
    ..toastPosition = EasyLoadingToastPosition.center
    ..animationStyle = EasyLoadingAnimationStyle.opacity
    ..indicatorSize = 44
    ..radius = 6
    ..progressColor =  AppColors.mainColor
    ..backgroundColor = AppColors.mainColor
    ..indicatorColor = AppColors.mainColor
    ..textColor = AppColors.white
    ..maskColor =  AppColors.mainColor

    ..userInteractions = true
    ..dismissOnTap = false;

}