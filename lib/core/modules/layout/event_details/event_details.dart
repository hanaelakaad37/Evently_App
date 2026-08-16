import 'package:evently/core/models/event_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../config/theme/app_colors.dart';
import '../../../data_source/category_data_source.dart';
import '../../../models/category_data_model.dart';
import '../../../provider/setting_provider.dart';
import '../../../routes/app_routes_name.dart';
import '../../../utills/firebase_claude_services.dart';
class EventDetails extends StatelessWidget {
  final EventModel eventModel;
  const EventDetails({super.key,required this.eventModel});

  @override
  Widget build(BuildContext context) {
    final category = CategoryDataSource.getCategoryByID(eventModel.categoryID);

    final theme =Theme.of(context);
    final SettingProvider provider = Provider.of<SettingProvider>(context);
    return Scaffold(

      appBar: AppBar(
        leading:GestureDetector(
          onTap: (){
            Navigator.pushReplacementNamed(context,AppRoutesName.layoutRoute);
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
        title:Text("Event details",style:theme.textTheme.bodyLarge?.copyWith(fontSize: 18) ,),
        centerTitle: true,

        actions: [
          GestureDetector(
            onTap: (){
              Navigator.pushNamed(
                context,
                AppRoutesName.editEventRoute,
                arguments: eventModel,
              );
            },
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: provider.isDark()?AppColors.inputsDark:AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color:  provider.isDark()?AppColors.strokeDark:AppColors.stroke
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Assets.icons.edit2.svg(),
              ),
            ),
          ),
          SizedBox(width: 10,),


          GestureDetector(
            onTap: ()
                  async {
                  try {
                  await FirebaseClaudeServices.deleteEventData(eventModel);

                  if (context.mounted) {
                  Navigator.pop(context);
                  }
                  } catch (e) {
                  print(e);
                  }
            },
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: provider.isDark()?AppColors.inputsDark:AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                    color:  provider.isDark()?AppColors.strokeDark:AppColors.stroke
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Assets.icons.trash.svg(),
              ),
            ),
          ),


        ],
      ),


      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: provider.isDark()?AppColors.strokeDark:AppColors.stroke
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child:provider.isDark()?category.darkIm!.image(fit: BoxFit.cover,):category.img!.image(fit: BoxFit.cover,),

              ),
            ),



            Text(eventModel.title,style: theme.textTheme.titleMedium?.copyWith(color: provider.isDark()?AppColors.white:AppColors.black),),

            Container(
              width: double.infinity,
              height: 76,
              decoration: BoxDecoration(
                color: provider.isDark()?AppColors.inputsDark:AppColors.white ,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: provider.isDark()?AppColors.strokeDark:AppColors.stroke
                ),
              ),
              child: ListTile(
               leading: Container(
                 width: 44,
                 height: 44,
                 decoration: BoxDecoration(
                   color: provider.isDark()?AppColors.inputsDark:AppColors.white,
                   borderRadius: BorderRadius.circular(8),
                   border: Border.all(
                       color:  provider.isDark()?AppColors.strokeDark:AppColors.stroke
                   ),
                 ),
                 child: Padding(
                   padding: const EdgeInsets.all(8.0),
                   child:  provider.isDark()?Assets.icons.calendarAddDark.svg():Assets.icons.calendarAddLight.svg(),

                 ),
               ),
                title: Text(DateFormat("dd, MMM yyyy").format(eventModel.selectedDateTime),style:theme.textTheme.bodyLarge?.copyWith(color: provider.isDark()?AppColors.mainColorDark:AppColors.black) ,),
                subtitle: Text(eventModel.selectedTime.format(context),style:theme.textTheme.bodyLarge?.copyWith(color: provider.isDark()?AppColors.white:AppColors.disable)),
              ),

              ),

            Text("Description",style: theme.textTheme.titleMedium?.copyWith(color: provider.isDark()?AppColors.white:AppColors.black),),


            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: provider.isDark()?AppColors.inputsDark:AppColors.white ,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: provider.isDark()?AppColors.strokeDark:AppColors.stroke
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(child: Text(eventModel.description,style: theme.textTheme.bodyMedium?.copyWith(color: provider.isDark()?AppColors.white:AppColors.black),)),
              ),


            ),





          ],
        ),
      ),
    );
  }
}
