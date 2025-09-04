
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:vidsaver/views/home_view/home_screen.dart';
import 'package:vidsaver/views/onboarding/widgets/my_button.dart';

import '../../controller/intro/onboarding_controller.dart';
import 'onboarding_1_screen.dart';
import 'onboarding_2_screen.dart';
import 'onboarding_3_screen.dart';

class IntroScreen extends StatelessWidget {
   IntroScreen({super.key});

  final onBoardingModel=Get.put(OnBoardingViewModel());

  @override
  Widget build(BuildContext context) {
    final height =MediaQuery.of(context).size.height;
    final width =MediaQuery.of(context).size.width;

    return Scaffold(
      body:Stack(
        children: [

          PageView(
            controller: onBoardingModel.controller,
            onPageChanged: (value)
            {
              !(value==2)?onBoardingModel.makeLast(false):onBoardingModel.makeLast(true) ;
            },
            children: [
              Onboarding1Screen(),
              Onboarding2Screen(),
              Onboarding3Screen(),
            ],

          ),


          Container(
            alignment: Alignment(0,0.08),
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: SmoothPageIndicator(
                controller: onBoardingModel.controller,
                count: 3,
              effect: WormEffect(
                dotColor: Colors.white.withOpacity(0.7),
                activeDotColor: Colors.white,
                dotWidth: 12,
                dotHeight: 12,
                paintStyle: PaintingStyle.stroke
              ),

            ),
          ),

          Container(
            alignment: Alignment(0,0.8),
            child: Obx((){
              return onBoardingModel.isLast.value
                  ?

              MyButton(label: "Get Started", height: height*0.06,width: width*0.8,
                  onTap:
                      (){
                        Get.offAll(()=>HomeScreen());
                        Get.delete<OnBoardingViewModel>();

                      }
              ) :

              MyButton(label: "Next",height: height*0.06,width: width*0.8,
                  onTap:
                      ()=>onBoardingModel.controller.nextPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn)
              );

            }),
          )
        ],
      ),
    );
  }
}
