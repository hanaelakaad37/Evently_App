import 'package:evently/core/modules/authentication/forget_password.dart';
import 'package:evently/core/modules/authentication/login.dart';
import 'package:evently/core/modules/authentication/register.dart';
import 'package:evently/core/modules/layout/add_event/add_event.dart';
import 'package:evently/core/modules/layout/edit_event/edit_event.dart';
import 'package:evently/core/modules/layout/event_details/event_details.dart';
import 'package:evently/core/modules/layout/layout_view.dart';
import 'package:evently/core/modules/onboarding/lets_start.dart';
import 'package:evently/core/modules/onboarding/onboarding.dart';
import 'package:evently/core/modules/splash/splash_view.dart';
import 'package:evently/core/routes/app_routes_name.dart';
import 'package:flutter/material.dart';

import '../models/event_model.dart';



abstract class RouteConfig {

  static Route<dynamic>? onGenerateRoute(RouteSettings setting){
    switch (setting.name){
      case AppRoutesName.initialRoute:
        return MaterialPageRoute(builder: ((context) => const SplashView()));
      case AppRoutesName.letsStartRoute:
        return MaterialPageRoute(builder: ((context) => const LetsStart()));
      case AppRoutesName.onboardingRoute:
        return MaterialPageRoute(builder: ((context) => const Onboarding()));

      case AppRoutesName.loginRoute:
        return MaterialPageRoute(builder: ((context) => const Login()));

      case AppRoutesName.registerRoute:
        return MaterialPageRoute(builder: ((context) => const Register()));

      case AppRoutesName.forgetPasswordRoute:
        return MaterialPageRoute(builder: ((context) => const ForgetPassword()));

      case AppRoutesName.layoutRoute:
        return MaterialPageRoute(builder: ((context) => const LayoutView()));

      case AppRoutesName.addEventRoute:
        return MaterialPageRoute(builder: ((context) => const AddEvent()));

      case AppRoutesName.eventDetailsRoute:
        final eventModel = setting.arguments as EventModel;
        return MaterialPageRoute(builder: ((context) =>  EventDetails(eventModel: eventModel,)));

      case AppRoutesName.editEventRoute:
        final eventModel = setting.arguments as EventModel;
        return MaterialPageRoute(builder: ((context) =>  EditEvent(eventModel: eventModel,)));

      default:
        return null;
    }
  }
}