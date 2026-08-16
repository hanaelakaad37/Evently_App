import 'package:evently/core/modules/onboarding/widgets/onboarding_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/gen/assets.gen.dart';
import '../../config/theme/app_colors.dart';
import '../../provider/setting_provider.dart';
import '../../routes/app_routes_name.dart';
class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    final SettingProvider provider =Provider.of<SettingProvider>(context);
    final theme=Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:Assets.images.evently2.image() ,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GestureDetector(
              onTap: (){Navigator.pushReplacementNamed(context,AppRoutesName.loginRoute);},
              child: Container(
                width: 63,
                height: 32,
                alignment: Alignment.center,

                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: provider.isDark()?AppColors.inputsDark:AppColors.white,
                    border: Border.all(
                      color: provider.isDark()?AppColors.mainColorDark:AppColors.stroke,
                    )
                ),
                child: Text("Skip",style: theme.textTheme.titleLarge?.copyWith(fontSize: 14,color:provider.isDark()?AppColors.white:AppColors.mainColor,),),
              ),
            )
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Expanded(child: OnboardingCard())
          ],
        ),
      ),
    );
  }
}
