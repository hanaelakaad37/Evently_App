import 'package:flutter/material.dart';
class SettingProvider extends ChangeNotifier{
  ThemeMode currentThemeMode =ThemeMode.light;

  void changeThemeMode(ThemeMode themeMode){
    currentThemeMode=themeMode;


    notifyListeners();


  }
  bool isDark()=>(currentThemeMode==ThemeMode.dark);
}