
import 'package:evently/core/provider/setting_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../config/theme/app_colors.dart';
class ThemeRow extends StatefulWidget {
  const ThemeRow({super.key});

  @override
  State<ThemeRow> createState() => _ThemeRowState();
}

class _ThemeRowState extends State<ThemeRow> {
  @override
  Widget build(BuildContext context) {
    final SettingProvider provider =Provider.of<SettingProvider>(context);
    final theme=Theme.of(context);
    return Row(
      children: [
        Expanded(child: Text("Theme",style: theme.textTheme.titleMedium?.copyWith(color: AppColors.mainColor),)),
       GestureDetector(
         onTap: (){
           provider.changeThemeMode(ThemeMode.light);
         },
         child:  Container(
           alignment: Alignment.center,
           padding: EdgeInsets.symmetric(horizontal: 16,vertical: 4),
           decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(8),
               color: provider.isDark()?AppColors.inputsDark:AppColors.mainColor,
               border: Border.all(
                   color:provider.isDark()?AppColors.strokeDark:AppColors.mainColor,
               )
           ),
           child: Assets.icons.sun.svg(),
         ),
       ),
        SizedBox(width: 8,),

        GestureDetector(
          onTap: (){
            provider.changeThemeMode(ThemeMode.dark);
          },
          child:    Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 4),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: provider.isDark()?AppColors.mainColorDark:AppColors.white,
                border: Border.all(
                    color:  provider.isDark()?AppColors.mainColorDark:AppColors.stroke,
                )
            ),
            child: Assets.icons.moon.svg(),
          ),
        ),

      ],
    );
  }
}
