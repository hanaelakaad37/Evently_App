import 'dart:async';

import 'package:evently/core/routes/app_routes_name.dart';
import 'package:flutter/material.dart';

import '../../config/gen/assets.gen.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();


}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Timer(Duration(seconds: 3), (){
      Navigator.pushReplacementNamed(context, AppRoutesName.letsStartRoute);
    });
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        child:   Assets.images.evently.image(color:theme.primaryColor),
      )
    );
  }
}
