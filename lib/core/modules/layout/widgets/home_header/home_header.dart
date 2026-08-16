import 'package:evently/core/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../config/gen/assets.gen.dart';
import '../../../../provider/setting_provider.dart';
class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    final SettingProvider provider =Provider.of<SettingProvider>(context);
    return  Column(
      children: [
        Row(

          children: [
            Text("Welcome Back ✨"
              ,style: theme.textTheme.bodyMedium,
            ),

              Spacer(),
            GestureDetector(
              onTap:(){
                provider.isDark()? provider.changeThemeMode(ThemeMode.light): provider.changeThemeMode(ThemeMode.dark);
                },
              child: provider.isDark()?Assets.icons.moon.svg(): Assets.icons.darkSun.svg(),
            ),
           SizedBox(width: 8,),
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: provider.isDark()?AppColors.mainColorDark:AppColors.mainColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text("EN",
                  style: theme.textTheme.titleSmall?.copyWith(color: AppColors.white),
                ),
              ),
            )

          ],
        ),
        Row(
          children: [
            Text("John Safwat",
              style: theme.textTheme.titleLarge,
            )
          ],
        )
      ],
    );
  }
}

