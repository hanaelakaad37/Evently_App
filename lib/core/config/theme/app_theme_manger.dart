import 'package:evently/core/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

abstract class AppThemeManger {
  static ThemeData getLightTheme()=>ThemeData(
      primaryColor:AppColors.mainColor ,
      scaffoldBackgroundColor:AppColors.background,


 bottomNavigationBarTheme: BottomNavigationBarThemeData(
   type: BottomNavigationBarType.fixed,

   selectedLabelStyle:TextStyle(
       fontFamily: 'Poppins',
       fontWeight: FontWeight.w400,
       fontSize: 12,
       color: AppColors.disable
   )
 ),

  textTheme: TextTheme(
          headlineSmall: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 24,
              color: AppColors.mainText
          ),
          titleLarge:TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: AppColors.mainText
          ),
          titleMedium: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: AppColors.mainText
          ),
          titleSmall: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: AppColors.mainText
          ),
          bodyLarge: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: AppColors.mainText
          ),
          bodyMedium:TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: AppColors.secText
          )
      ),


    /// appbar
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,

      ),
    )
  );

  static ThemeData getDarkTheme()=>ThemeData(
    textTheme: TextTheme(
      headlineSmall: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
          fontSize: 24,
          color: AppColors.white
      ),
     titleLarge:TextStyle(
       fontFamily: 'Poppins',
       fontWeight: FontWeight.w600,
       fontSize: 20,
       color: AppColors.white
     ),
      titleMedium: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w500,
          fontSize: 18,
          color: AppColors.white
      ),
      titleSmall: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: AppColors.white
      ),
      bodyLarge: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: AppColors.white
      ),
      bodyMedium:TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w400,
          fontSize: 14,
          color: AppColors.secTextDark
      )
    ),
      primaryColor:AppColors.mainColorDark,
      scaffoldBackgroundColor:AppColors.backgroundDark,
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
        ),
      )
  );


}