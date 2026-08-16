import 'package:evently/core/config/theme/app_colors.dart';
import 'package:evently/core/modules/widegets/button_widget.dart';
import 'package:evently/core/routes/app_routes_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/gen/assets.gen.dart';
import '../../provider/setting_provider.dart';
class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    final SettingProvider provider =Provider.of<SettingProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading:GestureDetector(
          onTap: (){
            Navigator.pushReplacementNamed(context, AppRoutesName.loginRoute);
          },
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: provider.isDark()?AppColors.inputsDark:AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color:  provider.isDark()?AppColors.strokeDark:AppColors.stroke
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Assets.icons.arrowBack.svg(),
              ),
            ),
          ) ,
        ),
        title:Text("Forget Password",style:theme.textTheme.titleMedium ,),
        centerTitle: true,
      ),

      body:Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Assets.images.changeSetting.image(),
            SizedBox(height: 32,),
            ButtonWidget(btnText: "Reset password")
          ],
        ),
      ),
    );
  }
}
