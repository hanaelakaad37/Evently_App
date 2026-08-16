import 'package:evently/core/config/gen/assets.gen.dart';
import 'package:evently/core/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:provider/provider.dart';

import '../../../provider/setting_provider.dart';
class ProfileSetting extends StatelessWidget {
  final String settingName;
  final Widget? switchIcon;
  final SvgGenImage? icon;

  const ProfileSetting({
    super.key,
    required this.settingName,
    this.icon,
    this.switchIcon
  });

  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    final SettingProvider provider = Provider.of<SettingProvider>(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke ),
        color: provider.isDark()?AppColors.inputsDark:AppColors.white
          
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child:Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(settingName,style: theme.textTheme.bodyLarge,),
            icon?.svg() ?? switchIcon ?? const SizedBox(),

          ],
        )
      ),
    );
  }
}

