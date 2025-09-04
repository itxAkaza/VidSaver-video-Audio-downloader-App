import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:vidsaver/controller/saved_audio/saved_audio_controller.dart';
import '../../res/Color/app_colors.dart';
import '../../res/assets/image_assets.dart';

class SavedAudiosScreen extends StatelessWidget {
  SavedAudiosScreen({super.key});

  final SavedAudioController audioController = Get.find<SavedAudioController>();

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
          title: Text("Saved Audios",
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

        body: Obx(() {
          if (audioController.isLoading.value)
          {
             return Center(child: CircularProgressIndicator(color: Colors.white.withOpacity(0.5)));
          }

          if (audioController.audios.isEmpty)
          {
            return Center(
              child: Text(
                "No audios found",
                style: GoogleFonts.poppins(fontSize: 16, color: Colors.white,fontWeight: FontWeight.bold),
              ),
            );
          }

          return ListView.builder(
            itemCount: audioController.audios.length,
            itemBuilder: (context, index) {
              final audio = audioController.audios[index];
              return Column(
                children: [
                  //------------main audio--------------
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                    child: Slidable(
                      key: ValueKey(audio["path"]),
                      endActionPane: ActionPane(
                        extentRatio: 0.25,
                        motion: const DrawerMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (_) => audioController.deleteAudio(index),
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,

                            icon: Icons.delete,
                            label: "Delete",
                          ),
                        ],
                      ),
                      child: ListTile(
                        leading: const Icon(Icons.music_note, color: Colors.white, size: 40),
                        title: Text(
                          audio["name"],
                          style: GoogleFonts.poppins(fontSize: 15, color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () => audioController.openAudio(audio["path"]),
                      ),
                    ),
                  ),
                  //------------Divider--------------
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
