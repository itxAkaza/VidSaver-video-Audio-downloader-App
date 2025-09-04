
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vidsaver/res/Color/app_colors.dart';

import '../../res/assets/image_assets.dart';

class Onboarding1Screen extends StatelessWidget {
  const Onboarding1Screen({super.key});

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

          children: [
            
            SizedBox(height: height*0.25,),
            Text(
                textAlign: TextAlign.center,
                "Copy & Paste Your URL Here",
                style:GoogleFonts.jost(
                  textStyle:  TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                )
            ),
            Center(
              child: Container(
                height: height*0.2,
                width: width*0.7,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(ImageAssets.on1),
                        fit: BoxFit.cover
                    )
                ),
              ),
            ),


            SizedBox(height: height*0.21,),

            Text(
              textAlign: TextAlign.center,
                "1. Open app, paste the link \n& tap \"Download\" ",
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
