

import 'package:flutter/foundation.dart';
import 'package:vidsaver/controller/home/uri_helper/uri_helper.dart';
import 'package:vidsaver/res/appurl/app_url.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import '../../data/network/dio_network_api_services.dart';

class HomeReposity
{

  final _apiServices=NetworkApiServices();


  // fot yt video download. we need 2 api gor download link
  Future<String> getYtDownloadLink(String ytUrl)async
  {

    Map<String, dynamic> body = {
      "url": ytUrl,
      "format": "mp4",
      "resolution": 1080
    };

    dynamic response=await _apiServices.postApi(body,AppUrl.youtubeUrl,apiHeader: AppUrl.youtubeHeaderPost);

    String jobId=response["jobId"];
    if(kDebugMode)
    {
      if(jobId.isEmpty)
      {
        print("no job id");
      }
      print(jobId);

    }

    await Future.delayed(Duration(seconds: 10));

    dynamic response2=await _apiServices.getApi(AppUrl.youtube2Url(jobId),apiHeader: AppUrl.youtubeHeader);
    String downloadLink=response2["downloadUrl"] ;

    if(kDebugMode)
    {
      if(downloadLink.isEmpty)
      {
        print("no yt d link");
      }
      print(downloadLink);

    }

    return downloadLink;

  }


  // for instagram download link
  Future<String> getInstagramDownloadLink(String igUrl)async
  {

    dynamic response=await _apiServices.getApi(AppUrl.instagramUrl(igUrl),apiHeader: AppUrl.instagramHeader);
    String downloadLink=response["result"][0]["url"];
    return downloadLink;

  }



  // for facebook download link
  Future<String> getFaceBookDownloadLink(String fbUrl)async
  {

    dynamic response=await _apiServices.getApi(AppUrl.facebookUrl(fbUrl),apiHeader: AppUrl.facebookHeader);
    String downloadLink=response["data"]["download"]["hd"]["url"] ;
    return downloadLink;

  }





  //for downloading
  Future<void> downloadVideo(String url, String savePath, Function(int, int) onProgress) async
  {

    await _apiServices.downloadFile(url, savePath,onProgress: onProgress);

  }


  Future<List<String>> getYtAudioDownloadLink(String ytId)async
  {

    final yt=YoutubeExplode();
    List<String>tem=[];
    dynamic response=await _apiServices.getApi(AppUrl.youtubeAudioUrl(ytId),apiHeader: AppUrl.youtubeAudioHeader);

    String progressId=response["progressId"];
    var video =await yt.videos.get(ytId);
    String title=UrlHelper.getShortTitle(video.title);

    if(kDebugMode)
    {
      print(title);
    }
    tem.add(title);

    int retries = 3;
    for (int i = 0; i < retries; i++)
    {
      await Future.delayed(Duration(seconds: 10));
      dynamic response2=await _apiServices.getApi(AppUrl.youtubeAudio2Url(progressId),apiHeader: AppUrl.youtubeAudioHeader);

      bool finished = response2["finished"] ?? false;

      if (finished)
      {
        String downloadLink = response2["downloadUrl"];
        tem.add(downloadLink);
        return tem;
      }

    }

    // If not finished after retries, return title + empty link
    tem.add("");
    return tem;


  }





}

// ------for yt extra credit------













