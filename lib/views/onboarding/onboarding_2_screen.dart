import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../res/Color/app_colors.dart';
import '../../res/assets/image_assets.dart';

class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final height=MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
          color: AppColors.AppColor,
          image: DecorationImage(
              image: AssetImage(ImageAssets.dots),
              fit: BoxFit.cover
          )
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [

            SizedBox(height: height*0.2,),
            Text(
                textAlign: TextAlign.center,
                "Videos",
                style:GoogleFonts.jost(
                  textStyle:  TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 40,
                  ),
                )
            ),
            Center(
              child: Container(
                height: height*0.2,
                width: width*0.5,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(ImageAssets.on2),
                        fit: BoxFit.cover
                    )
                ),
              ),
            ),


            SizedBox(height: height*0.22,),

            Text(
                textAlign: TextAlign.center,
                "2. Download videos from \nFacebook,Instagram, Youtube",
                style:GoogleFonts.jost(
                  textStyle:  TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 22,
                  ),
                )
            ),









          ],
        ),
      ),
    );
  }
}
