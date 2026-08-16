

import 'package:evently/core/config/theme/app_colors.dart';
import 'package:evently/core/data_source/category_data_source.dart';
import 'package:evently/core/models/event_model.dart';
import 'package:evently/core/modules/layout/event_details/event_details.dart';
import 'package:evently/core/modules/layout/widgets/event_card/event_card.dart';
import 'package:evently/core/modules/layout/widgets/home_header/home_header.dart';
import 'package:evently/core/routes/app_routes_name.dart';
import 'package:evently/core/utills/firebase_claude_services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../provider/setting_provider.dart';
import '../widgets/tabBarItem/tab_bar_item.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    final SettingProvider provider = Provider.of<SettingProvider>(context);

    return Scaffold(


      body:SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            HomeHeader(),
            SizedBox(height:32,),
            DefaultTabController(
                length: CategoryDataSource.categouries.length,
                child: TabBar(
                  onTap: (index){
                    setState(() {
                      _selectedIndex=index;
                    });
                  },
                 isScrollable: true,
                    indicator: BoxDecoration(),
                    tabAlignment: TabAlignment.start,
                    labelPadding: EdgeInsets.symmetric(horizontal: 8),
                    dividerHeight: 0,
                    
                    tabs: CategoryDataSource.categouries.map(
                        (e)=>TabBarItem(categoryDataModel:e,isSelected: _selectedIndex==CategoryDataSource.categouries.indexOf(e),)
                    ).toList()
                )),

/*
             FutureBuilder(
                 future: FirebaseClaudeServices().getEventData(),
                 builder: (context,snapshot){
                   if(snapshot.connectionState==ConnectionState.waiting){
                     return CircularProgressIndicator();
                   }
                   if(snapshot.hasError){
                     return Text(snapshot.error.toString());
                   }


                  List<EventModel> eventsList =snapshot.data ?? [];
                   if(eventsList.isEmpty) return Text("No Events");
                 return  Expanded(
                     child: ListView.separated(
                         padding: const EdgeInsets.only(top: 32 ,bottom:32),

                         itemBuilder: (context,index){
                           return EventCard(
                             eventModel:eventsList[index]
                           );
                         },
                         separatorBuilder: (context,index){
                           return SizedBox(height: 16,);
                         },
                         itemCount: eventsList.length),

                   );

                 },)


*/


          StreamBuilder(
              stream: FirebaseClaudeServices.getRealTimeEventData(CategoryDataSource.categouries[_selectedIndex].id),
            builder: (context,snapshot){
              if(snapshot.connectionState==ConnectionState.waiting){
                return CircularProgressIndicator();
              }
              if(snapshot.hasError){
                return Text(snapshot.error.toString());
              }


              List<EventModel> eventsList =snapshot.data!.docs.map((data){
                return data.data();
              }).toList();
              if(eventsList.isEmpty) return Text("No Events");
              return  Expanded(
                child: ListView.separated(
                    padding: const EdgeInsets.only(top: 32 ,bottom:32),

                    itemBuilder: (context,index){
                      return GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutesName.eventDetailsRoute,
                            arguments: eventsList[index],
                          );
                        },
                        child: EventCard(
                            eventModel:eventsList[index]
                        ),
                      );
                    },
                    separatorBuilder: (context,index){
                      return SizedBox(height: 16,);
                    },
                    itemCount: eventsList.length),

              );

            },)


          ],
        ),
      ))
    );
  }
}
