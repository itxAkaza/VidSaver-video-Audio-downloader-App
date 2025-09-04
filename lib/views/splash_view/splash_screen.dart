import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vidsaver/res/Color/app_colors.dart';

import '../../controller/splash/splash__controller.dart';
import '../../res/assets/image_assets.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final splashController=Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    final height =MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [


          Center(
            child: Text(
                textAlign: TextAlign.center,
                "VidSaver",
                style:GoogleFonts.jost(
                  textStyle:  TextStyle(
                    color: AppColors.AppColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 40,
                  ),
                )
            ),
          ),


        ],
      ),

    );
  }
}
