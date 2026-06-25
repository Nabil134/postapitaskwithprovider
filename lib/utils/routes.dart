import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:postapitask/utils/routes_name.dart';
import 'package:postapitask/views/home_view.dart';
import 'package:postapitask/views/login_view.dart';
import 'package:postapitask/views/splash_view.dart';

class Routes{
  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
      case RoutesName.splash:
        return MaterialPageRoute(builder: (context) => SplashView(),);
      case RoutesName.login:
        return MaterialPageRoute(builder: (context) => LoginView(),);
      case RoutesName.home:
        return MaterialPageRoute(builder: (context) => HomeView(),);
      default:
        return MaterialPageRoute(builder: (context) => Scaffold(body: Center(child: Text("No Route Found:${settings.name}"),),),);
    }
  }
}