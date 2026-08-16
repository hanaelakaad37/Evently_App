import 'package:bot_toast/bot_toast.dart';
import 'package:evently/core/config/theme/app_theme_manger.dart';
import 'package:evently/core/modules/layout/event_details/event_details.dart';
import 'package:evently/core/provider/setting_provider.dart';
import 'package:evently/core/routes/app_routes_name.dart';
import 'package:evently/core/routes/route_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/services/easyloading/easyloading.dart';

void main()async {

 WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  configureEasyLoading();
  runApp(ChangeNotifierProvider(create: ((context) => SettingProvider()),child: const MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    final SettingProvider provider =Provider.of<SettingProvider>(context);

    return MaterialApp(
      title: 'Evently',
      themeMode:provider.currentThemeMode,
      theme: AppThemeManger.getLightTheme(),
      darkTheme: AppThemeManger.getDarkTheme(),
      debugShowCheckedModeBanner: false,

  initialRoute: AppRoutesName.initialRoute,
    onGenerateRoute: RouteConfig.onGenerateRoute,
      builder: EasyLoading.init(
        builder: BotToastInit()
      ),

    );
  }
}

