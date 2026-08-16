import 'package:evently/core/config/theme/app_colors.dart';
import 'package:evently/core/modules/widegets/button_widget.dart';
import 'package:evently/core/modules/onboarding/widgets/language.dart';
import 'package:evently/core/modules/onboarding/widgets/theme.dart';
import 'package:evently/core/routes/app_routes_name.dart';
import 'package:flutter/material.dart';
import 'package:evently/core/config/theme/app_theme_manger.dart';

import '../../config/gen/assets.gen.dart';
class LetsStart extends StatefulWidget {
  const LetsStart({super.key});

  @override
  State<LetsStart> createState() => _LetsStartState();
}

class _LetsStartState extends State<LetsStart> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title:Center(child:  Assets.images.evently2.image()) ,
      ),
      body:Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Assets.images.beingCreative.image(),
            SizedBox(height: 32,),
            Text("Personalize Your Experience",style: theme.textTheme.titleLarge),
            SizedBox(height: 16,),
            Text("Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.", style: theme.textTheme.bodyMedium?.copyWith(fontSize: 16,height: 1.5),),
            SizedBox(height: 24,),
            Language(),
            SizedBox(height: 16,),
            ThemeRow(),
            SizedBox(height: 24,),

            ButtonWidget(btnText: "Let’s start", onPressed: ()=> Navigator.pushReplacementNamed(context,AppRoutesName.onboardingRoute),)
          ],
        ),
      ),
    );
  }
}
