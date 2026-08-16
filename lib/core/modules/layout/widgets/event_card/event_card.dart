import 'package:evently/core/config/theme/app_colors.dart';
import 'package:evently/core/models/event_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../config/gen/assets.gen.dart';
import '../../../../data_source/category_data_source.dart';
import '../../../../provider/setting_provider.dart';
class EventCard extends StatelessWidget {
  final EventModel eventModel;
  const EventCard({super.key,required this.eventModel});

  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    final SettingProvider provider =Provider.of<SettingProvider>(context);
    return Stack(
      children: [
        Container(
          width: double.infinity,

          decoration: BoxDecoration(

            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: provider.isDark()?AppColors.strokeDark:AppColors.stroke
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: provider.isDark()?CategoryDataSource.getCategoryByID(eventModel.categoryID).darkIm?.image(fit: BoxFit.cover,):CategoryDataSource.getCategoryByID(eventModel.categoryID).img?.image(fit: BoxFit.cover,),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: provider.isDark()?AppColors.backgroundDark:AppColors.background,
              border: Border.all(
                color:  provider.isDark()?AppColors.strokeDark:AppColors.stroke,
              ),
              borderRadius: BorderRadius.circular(8)
            ),
            child:Text(DateFormat('dd MM ').format(eventModel.selectedDateTime) ,style:theme.textTheme.bodyLarge?.copyWith(color: provider.isDark()?AppColors.mainColorDark:AppColors.mainColor) ) ,
          ),
        ),

       Positioned(
         bottom: 0,
           left: 0,
           right: 0,
           child:  Padding(
             padding: const EdgeInsets.all(8.0),
             child: Container(
               padding: EdgeInsets.all(8),
               decoration: BoxDecoration(
                   color: provider.isDark()?AppColors.backgroundDark:AppColors.background,
                   border: Border.all(
                     color:  provider.isDark()?AppColors.strokeDark:AppColors.stroke,
                   ),
                   borderRadius: BorderRadius.circular(8)
               ),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Expanded(child: Text(
                 eventModel.title,
                     style: theme.textTheme.bodyLarge?.copyWith(fontSize: 14)
                     ,softWrap: true,)),

                   Assets.icons.heart.svg()
                 ],
               ),
             ),
           ), )


      ],
    );
  }
}
