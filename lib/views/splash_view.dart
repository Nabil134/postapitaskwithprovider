import 'package:flutter/material.dart';
import 'package:postapitask/services/splash_service.dart';
import 'package:postapitask/utils/app_colors.dart';
import 'package:postapitask/utils/app_images.dart';

class SplashView extends StatefulWidget {
   SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  SplashService splashService = SplashService();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    splashService.checkAuthentication(context);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(child: Image.asset(AppImages.appLogo),),
    );
  }
}
