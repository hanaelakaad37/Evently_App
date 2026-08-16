import 'package:evently/core/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../provider/setting_provider.dart';
import '../widgets/event_card/event_card.dart';
class FavoriteView extends StatefulWidget {
  const FavoriteView({super.key});

  @override
  State<FavoriteView> createState() => _FavoriteViewState();
}

class _FavoriteViewState extends State<FavoriteView> {

  @override
  Widget build(BuildContext context) {
    final SettingProvider provider = Provider.of<SettingProvider>(context);

    final theme =Theme.of(context);
    return Scaffold(

      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
            child: Column(
                    children: [
            TextField(
              cursorColor: AppColors.mainColor,

              decoration: InputDecoration(
                 hint: Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text("Search for event" ,style: theme.textTheme.bodyMedium,),
                     provider.isDark()?Assets.icons.searchDark.svg():Assets.icons.searchLight.svg()
                   ],
                 ),
                filled: true,
                fillColor: provider.isDark()?AppColors.inputsDark:AppColors.white,
                border: OutlineInputBorder(
                    borderRadius:BorderRadius.circular(16),
                    borderSide:BorderSide(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke) ),
                enabledBorder: OutlineInputBorder(
                    borderRadius:BorderRadius.circular(16),
                    borderSide:BorderSide(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke) ),

                focusedBorder:  OutlineInputBorder(
                    borderRadius:BorderRadius.circular(16),
                    borderSide:BorderSide(color:provider.isDark()?AppColors.strokeDark:AppColors.stroke) ),
              ),


            ),
                    /*  Expanded(
                        child: ListView.separated(
                            padding: const EdgeInsets.only(top: 32 ,bottom:32),

                            itemBuilder: (context,index){
                              return EventCard();
                            },
                            separatorBuilder: (context,index){
                              return SizedBox(height: 16,);
                            },
                            itemCount: 5),

                      ),*/
                    ],
                  ),
          ))
    );
  }
}
