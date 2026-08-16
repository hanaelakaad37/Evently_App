import 'package:evently/core/modules/layout/widgets/profile_setting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:provider/provider.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../config/theme/app_colors.dart';
import '../../../provider/setting_provider.dart';
class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  bool status=false;
  @override
  Widget build(BuildContext context) {
    final SettingProvider provider = Provider.of<SettingProvider>(context);
    final theme =Theme.of(context);
    return Scaffold(
      body:SafeArea(child:  Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical:32),
        child: Center(child: Column(
          spacing: 16,
          children: [

            ClipRRect(

                borderRadius: BorderRadius.circular(60),
                child:Container(
                  width: 116,
                  height: 116,
                  child:  Assets.images.routeLogo.image(fit: BoxFit.cover),
                )
            ),
            Text("John Safwat",style: theme.textTheme.titleLarge,),
            Text("johnsafwat.route@gmail.com",style: theme.textTheme.bodyMedium,),

            ProfileSetting(settingName:"Dark mode" ,
              switchIcon: FlutterSwitch(
                width: 50.0,
                height: 28.0,
               activeColor: AppColors.mainColorDark,
                inactiveColor:AppColors.disable ,
                toggleSize: 20.0,
                value: status,
                borderRadius: 30.0,
                padding: 8.0,
                onToggle: (val) {
                  setState(() {
                    status = val;
                    provider.isDark()? provider.changeThemeMode(ThemeMode.light): provider.changeThemeMode(ThemeMode.dark);
                  });
                },
              ),),
            ProfileSetting(settingName: "Language",icon: provider.isDark()?Assets.icons.arrowRightDark:Assets.icons.arrowRightLight,),


            ProfileSetting(settingName: "Logout",icon: Assets.icons.logout,)

          ],
        )),
      ),),
    );
  }
}
