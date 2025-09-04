
import 'dart:async';

import 'package:get/get.dart';
import 'package:vidsaver/services/splash_services.dart';
import 'package:vidsaver/views/onboarding/intro_screen.dart';

class SplashController extends GetxController
{
  final splashService=SplashServices();



  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
   splashService.isLogin();

  }




}