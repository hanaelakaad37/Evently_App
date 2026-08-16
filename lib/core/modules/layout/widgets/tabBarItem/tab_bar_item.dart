import 'package:evently/core/config/theme/app_colors.dart';
import 'package:evently/core/models/category_data_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/setting_provider.dart';

class TabBarItem extends StatelessWidget {
  final CategoryDataModel categoryDataModel;
 final bool isSelected;
  const TabBarItem({super.key,
    required this.categoryDataModel,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final SettingProvider provider =Provider.of<SettingProvider>(context);

    return Container(
    padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
    decoration: BoxDecoration(
      color: isSelected? provider.isDark()?AppColors.mainColorDark:AppColors.mainColor :provider.isDark()?AppColors.inputsDark:AppColors.white,
      border: Border.all(color: isSelected? provider.isDark()?AppColors.mainColorDark:AppColors.mainColor :provider.isDark()?AppColors.strokeDark:AppColors.stroke,),
      borderRadius: BorderRadius.circular(16)  ,
    ),
      child: Row(
        children: [
          Icon(categoryDataModel.icon,
            color:isSelected? AppColors.white:provider.isDark()?AppColors.mainColorDark:AppColors.mainColor ,),
          SizedBox(width: 8,),
          Text(categoryDataModel.category,
            style:TextStyle(
              color: isSelected? AppColors.white:provider.isDark()?AppColors.white:AppColors.mainText ,),
            ),


        ],
      ),

    );
  }
}
