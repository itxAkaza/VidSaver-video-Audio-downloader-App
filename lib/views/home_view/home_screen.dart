import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_circular_progress_bar/simple_circular_progress_bar.dart';
import 'package:vidsaver/controller/home/home_controller.dart';
import 'package:vidsaver/controller/saved_video/saved_videos_controller.dart';
import 'package:vidsaver/views/home_view/widgets/my_textform_field.dart';
import 'package:vidsaver/views/onboarding/widgets/my_button.dart';
import 'package:vidsaver/views/saved_audio/saved_audio_screen.dart';
import 'package:vidsaver/views/saved_videos/saved_videos_screen.dart';

import '../../controller/saved_audio/saved_audio_controller.dart';
import '../../data/responses/status.dart';
import '../../res/Color/app_colors.dart';
import '../../res/assets/image_assets.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final formKey=GlobalKey<FormState>();
  final homeController=Get.put(HomeController());
  final controller=Get.put(SavedVideoController());
  final audioController = Get.put(SavedAudioController());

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
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.transparent,
        body: Stack(

          children: [
            // ----------Main Ui -------------------
            SingleChildScrollView(
              child: Column(
                  children:[

                    SizedBox(height: height*0.2,),

                    //----text from field---------
                    Form(
                      key: formKey,
                      child: Column(
                        children: [
                          Center(
                            child: MyTextformField(
                              height: height*0.15,
                              width: width*0.8,
                              PreIcon: Icons.link_sharp,
                              hintText: "paste link i.e https://example.com",
                              Controller: homeController.urlController,

                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Enter a link";

                                } else if (Uri.tryParse(value)?.hasAbsolutePath != true) {
                                  return "Invalid link";
                                }

                                return null;
                              },

                            ),
                          ),


                        ],
                      ),
                    ),

                    //----search button---------
                    Obx((){
                      return MyButton(label: "Search",
                        isHome: true,
                        isLoading: homeController.isLoading.value,
                        height: height*0.065,
                        width: width*0.9,
                        onTap: (){
                          if(formKey.currentState!.validate())//
                              {
                            homeController.processUrl();

                          }
                        },
                      );
                    }),

                    SizedBox(height: height*0.12,),

                    //----if Yt URL  then show option button---------

                    Obx((){
                      if(homeController.showYtOptions.value)
                      {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            //----mp4---------
                            InkWell(
                              onTap:()=>homeController.downloadYtVideo(),
                              child: Container(
                                height: 60,
                                width: 60,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  border: Border.all(
                                    color: AppColors.homeButtonColor
                                  ),
                                  borderRadius: BorderRadius.circular(10)
                                ),
                                child: Center(child: Text("mp4",style: TextStyle(color: Colors.white),)),
                              ),
                            ),
                            SizedBox(width: 10,),
                            //----m4a---------
                            InkWell(
                              onTap:()=>homeController.downloadYtAudio(),
                              child: Container(
                                height: 60,
                                width: 60,
                                decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    border: Border.all(
                                        color: AppColors.ButtonColor
                                    ),
                                    borderRadius: BorderRadius.circular(10)
                                ),
                                child: Center(child: Text("m4a",style: TextStyle(color: Colors.white),)),
                              ),
                            ),

                          ],
                        );
                      }
                      else
                      {
                        return SizedBox.shrink();
                      }

                    }),


                    //----if download link get then show download button---------

                    Obx(() {
                      if (homeController.downloadUrl.value.isNotEmpty)
                      {
                        //----if download button tap then show loading ---------
                        return homeController.showDownloadLoading.value==true ?

                        ValueListenableBuilder<double>(
                          valueListenable: homeController.progressNotifier,
                          builder: (context, value, child) {
                            return SimpleCircularProgressBar(
                              valueNotifier: homeController.progressNotifier,
                              maxValue: 100,
                              size: 100,
                              startAngle: 45,
                              mergeMode: true,
                              progressStrokeWidth: 10,
                              backStrokeWidth: 10,
                              backColor: Colors.blueGrey,
                              progressColors: const [Colors.cyan, Colors.redAccent,Colors.purple],
                              onGetText: (val) => Text(
                                "${val.toInt()}%",
                                style: TextStyle(color: Colors.white, fontSize: 22),
                              ),
                            );
                          },
                        )
                            :
                        GestureDetector(
                          onTap: (){
                            homeController.downloadFile();
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              height: height*0.08,
                              width: width*0.8,
                              decoration: BoxDecoration(
                                color: AppColors.ButtonColor,

                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Obx( ()=> Container(
                                    height: height*0.08,
                                    width: width*0.17,
                                    decoration: BoxDecoration(
                                        image: DecorationImage(
                                            image:
                                            homeController.platformValue.value=="youtube" ?
                                            AssetImage(ImageAssets.yt) :
                                            homeController.platformValue.value=="instagram" ?
                                            AssetImage(ImageAssets.ig) :
                                            AssetImage(ImageAssets.fb)
                                            ,
                                            fit: BoxFit.cover
                                        )
                                    ),
                                  )),
                                  SizedBox(width: width*0.15,),
                                  Center(
                                    child: Text("Download",
                                      style: GoogleFonts.jost(
                                        textStyle:  TextStyle(
                                          color:Colors.white,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 19,
                                        ),
                                      ),
                                    ),
                                  )


                                ],
                              ),



                            ),
                          ),
                        );
                      }


                      return SizedBox.shrink();
                    }),



                  ]
              ),
            ),

            // ----------Go to saved videos  -------------------
            GestureDetector(
              onTap:(){
                controller.loadVideos();
                Get.to(()=>SavedVideosScreen());
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 40,bottom: 40),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.centerRight,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(8),topRight: Radius.circular(50),bottomLeft: Radius.circular(8),bottomRight: Radius.circular(8)),
                        child: Container(
                          height: height*0.15,
                          width: width*0.28,
                          decoration: BoxDecoration(
                              color: Colors.blueGrey
                          ),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Text("Videos",
                              style:  GoogleFonts.jost(
                                textStyle:  TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 19,
                                ),
                              ),

                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        right: -30,
                        child: SizedBox(
                          height: height * 0.1,
                          width: height * 0.1,
                          child: Image.asset(
                            ImageAssets.video,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ----------Go to saved Audios  -------------------
            GestureDetector(
              onTap:(){
                audioController.loadAudios();
                Get.to(()=>SavedAudiosScreen());
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 40,bottom: 40,right: 50),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.centerRight,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(8),topRight: Radius.circular(50),bottomLeft: Radius.circular(8),bottomRight: Radius.circular(8)),
                        child: Container(
                          height: height*0.15,
                          width: width*0.28,
                          decoration: BoxDecoration(
                              color: Colors.blueGrey
                          ),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Text("Audios",
                              style:  GoogleFonts.jost(
                                textStyle:  TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 19,
                                ),
                              ),

                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        right: -30,
                        child: SizedBox(
                          height: height * 0.1,
                          width: height * 0.1,
                          child: Image.asset(
                            ImageAssets.music,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
