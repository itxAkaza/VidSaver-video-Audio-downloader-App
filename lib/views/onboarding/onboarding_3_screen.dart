import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../res/Color/app_colors.dart';
import '../../res/assets/image_assets.dart';

class Onboarding3Screen extends StatelessWidget {
  const Onboarding3Screen({super.key});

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

            SizedBox(height: height*0.2,),
            Text(
                textAlign: TextAlign.center,
                "Music",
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
                height: height*0.21,
                width: width*0.48,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(ImageAssets.on3),
                        fit: BoxFit.cover
                    )
                ),
              ),
            ),


            SizedBox(height: height*0.209,),

            Text(
                textAlign: TextAlign.center,
                "3. Download music from\nfavourite Youtube artiest",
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
