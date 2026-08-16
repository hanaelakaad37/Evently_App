import 'package:evently/core/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
class Language extends StatefulWidget {
  const Language({super.key});

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(child: Text("Language" ,style: theme.textTheme.titleMedium?.copyWith(color: AppColors.mainColor),)),
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 16,vertical: 5.5),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.mainColor
          ),
          child: Text("English ",style: theme.textTheme.titleSmall?.copyWith(color:AppColors.white),),
        ),
        SizedBox(width: 8,),
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 16,vertical: 5.5),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.white,
            border: Border.all(
              color: AppColors.stroke
            )
          ),
          child: Text("Arabic",style: theme.textTheme.titleSmall?.copyWith(color:AppColors.mainColor),),
        ),
      ],
    );
  }
}
