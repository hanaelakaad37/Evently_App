import 'package:evently/core/config/theme/app_colors.dart';
import 'package:evently/core/modules/layout/profile/profile_view.dart';
import 'package:evently/core/routes/app_routes_name.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/gen/assets.gen.dart';
import '../../provider/setting_provider.dart';
import 'add_event/add_event.dart';
import 'favorite/favorite_view.dart';
import 'home/home_view.dart';
class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  final List<Widget> _pages=[
    HomeView(),
    FavoriteView(),
    ProfileView()
  ];
  int _selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    final SettingProvider provider =Provider.of<SettingProvider>(context);

    final theme =Theme.of(context);
    return Scaffold(
      floatingActionButton: SizedBox(
        width: 45,
        height: 45,
        child:  ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: provider.isDark()?AppColors.mainColorDark:AppColors.mainColor,
              foregroundColor: AppColors.white,
              padding: EdgeInsets.all(8),
              elevation: 8,
              shadowColor:provider.isDark()?AppColors.mainColorDark:AppColors.mainColor,
            ),
            onPressed: () {
              Navigator.pushReplacementNamed(context, AppRoutesName.addEventRoute);
            },
            child:  Icon(Icons.add )
        ),

      ),

        body: _pages[_selectedIndex],
       bottomNavigationBar: BottomNavigationBar(
          backgroundColor: provider.isDark()?AppColors.backgroundDark:AppColors.background ,
         currentIndex: _selectedIndex,
         selectedItemColor: provider.isDark()?theme.primaryColorDark:theme.primaryColor,
         unselectedItemColor: provider.isDark()?AppColors.white:AppColors.disable,

         onTap: (index){
           setState(() {
             _selectedIndex=index;
           });
         },
          items: [
            BottomNavigationBarItem(

                activeIcon: Assets.icons.activeHome.svg(),
                icon:Assets.icons.home2.svg() ,
                label:"Home" ),

            BottomNavigationBarItem(
                activeIcon: Assets.icons.activeHeart.svg(),
                icon:Assets.icons.heart.svg()
                ,label:"Favorite" ),

            BottomNavigationBarItem(
              activeIcon: Assets.icons.activeUser.svg(),
                icon:Assets.icons.user.svg()
                ,label:"profile" ),
          ]),
    );
  }
}
