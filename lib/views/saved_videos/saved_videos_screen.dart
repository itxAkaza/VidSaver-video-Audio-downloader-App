import 'dart:io';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vidsaver/controller/saved_video/saved_videos_controller.dart';

import '../../res/Color/app_colors.dart';
import '../../res/assets/image_assets.dart';

class SavedVideosScreen extends StatelessWidget {
   SavedVideosScreen({super.key});


  final savedVideoController=Get.find<SavedVideoController>();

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
        appBar: AppBar(
            title: Text("Saved Videos",
              style:GoogleFonts.jost
                (
                textStyle:  TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 23,
                ),
              ),
            ),
          backgroundColor: Colors.transparent,
          iconTheme: IconThemeData(
            color: Colors.white
          ),
        ),

        body: Obx(()
        {
          if(savedVideoController.isLoading==true)
            {
              return Center(child: CircularProgressIndicator(color: Colors.white.withOpacity(0.5)));
            }

          if (savedVideoController.videos.isEmpty)
          {
            return Center(child: Text("No videos found",
              style:GoogleFonts.jost
                (
                textStyle:  TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
            ));
          }

          return ListView.builder(
            itemCount: savedVideoController.videos.length,
            itemBuilder: (context, index)
            {
              final video = savedVideoController.videos[index];

              return Column(
                children: [

                  // ----------Main video  UI -------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                    // ----------for slide to delete -------------------
                    child: Slidable(
                      endActionPane: ActionPane(
                          extentRatio: 0.25,
                          motion: DrawerMotion(),
                          children: [
                            SlidableAction(
                              key: ValueKey(video["name"].toString()),
                              onPressed: (_){
                                savedVideoController.deleteVideo(index);
                              },
                              backgroundColor: AppColors.homeButtonColor,
                              foregroundColor: Colors.white,
                              icon: Icons.delete,

                            ),

                          ]
                      ),
                      child: ListTile(

                        // ----------video thumbnail -------------------
                        leading:
                        video["thumbnail"] != null
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.file(
                                File(video["thumbnail"]),
                                width: width*0.2,
                                height: height*0.2,
                                fit: BoxFit.cover,
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(8)
                                ),
                                child:  Icon(Icons.play_arrow_outlined,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        )
                            : Icon(Icons.videocam, size: 40),

                        // ----------video name -------------------
                        title: Text(video["name"],
                          style:GoogleFonts.jost
                            (
                            textStyle:  TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () => savedVideoController.openVideo(video["path"]),

                      ),
                    ),
                  ),

                  // ----------divider -------------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(
                      color: Colors.blueGrey,
                      thickness: 1.5,
                    ),
                  )

                ],
              );


            },
          );
        }),
      ),
    );
  }
}
