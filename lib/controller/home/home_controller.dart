

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vidsaver/Utiles/utiles.dart';
import 'package:vidsaver/controller/home/uri_helper/uri_helper.dart';
import 'package:vidsaver/data/responses/status.dart';
import 'package:vidsaver/repository/home_repository/home_reposity.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import 'package:intl/intl.dart';

class HomeController extends GetxController
{
  final urlController = TextEditingController();
  final yt=YoutubeExplode();
  final homeRepo=HomeReposity();
  final urlNew="".obs;
  final progressNotifier = ValueNotifier<double>(0.0);
  final  isLoading=false.obs; //search  button loading

  final  downloadUrl = "".obs;
  final  error="".obs;
  final  platformValue="instagram".obs;
  final showDownloadLoading=false.obs;// download button
  final showYtOptions=false.obs;
  final ytAudioName="".obs;



  Future<void>downloadYtVideo()async
  {

    isLoading.value=true;
    showYtOptions.value=false;

    try
    {
      downloadUrl.value = (await homeRepo.getYtDownloadLink(urlNew.value)) ?? "";

      if(kDebugMode)
      {
        print(downloadUrl.value);
        if(downloadUrl.value.isEmpty)
        {
          print("no value");
        }

      }

      isLoading.value=false;

    }
    catch(e){
      Utils.toastMesseges(e.toString());
      error.value=e.toString();
      isLoading.value=false;

    }

  }

  Future<void>downloadYtAudio()async
  {
    isLoading.value=true;
    showYtOptions.value=false;

    try
    {
      String? videoId = UrlHelper.extractYouTubeVideoId(urlNew.value);

      if(videoId!=null)
      {
        var value = (await homeRepo.getYtAudioDownloadLink(videoId));
        ytAudioName.value=value[0];
        if(kDebugMode)
        {
          print(ytAudioName);
        }
        downloadUrl.value=value[1];

        if(kDebugMode)
        {
          print(downloadUrl.value);
          if(downloadUrl.value.isEmpty)
          {
            print("no value");
          }

        }
      }

      isLoading.value=false;
    }

    catch(e)
    {
      Utils.toastMesseges(e.toString());
      error.value=e.toString();
      isLoading.value=false;

    }






  }

  // for api call
  Future<void> processUrl() async
  {

    isLoading.value=true;
    if(kDebugMode)
    {
      print("process called");

    }

    platformValue.value="";
    String url = urlController.text.trim();
    urlNew.value=url;
    String platform = UrlHelper.getPlatformFromUrl(url);
    platformValue.value=platform;
    progressNotifier.value = 0; // reset here
    downloadUrl.value = "";
    ytAudioName.value="";



    if (platform == "youtube")
    {

      showYtOptions.value=true;
      isLoading.value=false;



    }

    else if (platform == "instagram")
    {

      try
      {
        downloadUrl.value = (await homeRepo.getInstagramDownloadLink(url)) ?? "";
        if(kDebugMode)
        {
          print(downloadUrl.value);
          if(downloadUrl.value.isEmpty)
          {
            print("no value");
          }

        }


      }
      catch(e){
        Utils.toastMesseges(e.toString());
        isLoading.value=false;
        error.value=e.toString();
      }

    }

    else if (platform == "facebook")
    {

      try
      {
        downloadUrl.value = (await homeRepo.getFaceBookDownloadLink(url)) ?? "";
        if(kDebugMode)
        {
          print(downloadUrl.value);
          if(downloadUrl.value.isEmpty)
          {
            print("no value");
          }
        }


      }
      catch(e){
        Utils.toastMesseges(e.toString());
        isLoading.value=false;
        error.value=e.toString();
      }


    }
    else
    {
      Utils.toastMesseges("Invalid Url /fb,ig,yt url expected");
    }

    if(downloadUrl.value.isEmpty && error.value.isNotEmpty )
    {
      Utils.toastMesseges("Something went Wrong.Try later!!");
    }


    isLoading.value=false;

  }




  //for downloading
  Future<void> downloadFile() async {

    showDownloadLoading.value=true;
    progressNotifier.value=0;

    if(downloadUrl.isEmpty)
    {
      return;
    }



    Directory? dir;
    String savePath="";

    final now = DateTime.now();
    final formattedDate = DateFormat('yyMd_Hms').format(now);
    if (Platform.isAndroid)
    {

      if(ytAudioName.value.isNotEmpty)
      {
        dir = Directory("/storage/emulated/0/Download/VidSaver/Audio");

        if (!await dir.exists()) {
          await dir.create(recursive: true);
        }


        savePath =
        "${dir.path}/audio_${ytAudioName}_$formattedDate.m4a";
        if(kDebugMode)
        {
          print(savePath);
        }

      }
      else
      {
        dir = Directory("/storage/emulated/0/Download/VidSaver");

        if (!await dir.exists())
        {
          await dir.create(recursive: true);
        }

        savePath = "${dir.path}/video_${DateTime.now().millisecondsSinceEpoch}.mp4";


      }


    }

    else if (Platform.isIOS)
    {
      if(ytAudioName.value.isNotEmpty)
      {
        dir = await getApplicationDocumentsDirectory();
        savePath =
        "${dir.path}/audio_${ytAudioName}_$formattedDate.m4a";
      }
      else
      {
        dir = await getApplicationDocumentsDirectory(); // sandboxed
        savePath = "${dir.path}/video_${DateTime.now().millisecondsSinceEpoch}.mp4";

      }

    }

    if(kDebugMode)
    {
      print(savePath);

    }


    await homeRepo.downloadVideo(
      downloadUrl.value,
      savePath,
          (received, total) {
        if (total != -1) {
          progressNotifier.value = (received / total * 100);
        }

      },

    );

    showDownloadLoading.value=false;
    downloadUrl.value="";

    ytAudioName.value.isEmpty ? Utils.toastMessegessuccess("Video has been Saved :)") :Utils.toastMessegessuccess("Audio has been Saved :)");




  }











}