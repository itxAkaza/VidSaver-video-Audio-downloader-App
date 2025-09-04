

import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:open_filex/open_filex.dart';
import 'dart:io';

import '../../Utiles/utiles.dart';

class SavedVideoController extends GetxController
{
  var videos = <Map<String, dynamic>>[].obs; // each map: {path, name, thumbnail}
  final  isLoading=false.obs;

  @override
  void onInit() {
    super.onInit();
    loadVideos();
  }


  Future<bool> _requestStoragePermissions() async
  {
    var status = await Permission.storage.status;
    if (!status.isGranted)
    {
      status = await Permission.storage.request();
    }
    if (!await Permission.manageExternalStorage.status.isGranted)
    {
      status = await Permission.manageExternalStorage.request();
    }

    return status.isGranted;
  }

  // add data to the list
  Future<void> loadVideos() async
  {
    isLoading.value=true;
    if (!await _requestStoragePermissions())
    {

    }


    videos.clear();
    Directory dir = Directory("/storage/emulated/0/Download/VidSaver");

    if (await dir.exists())
    {
      List<FileSystemEntity> files = dir.listSync();
      List<Map<String, dynamic>> temp = [];

      for (var file in files)
      {
        if (file is File && file.path.endsWith(".mp4")) {
          String name = file.path.split('/').last;


          final thumb = await VideoThumbnail.thumbnailFile(
            video: file.path,
            thumbnailPath: (await getTemporaryDirectory()).path,
            imageFormat: ImageFormat.PNG,
            maxHeight: 100,
            quality: 25,


          );

          temp.add(
              {
                "path": file.path,
                "name": name,
                "thumbnail": thumb,
              }
          );
        }
      }

      videos.value = temp;

    }


    isLoading.value=false;


  }


  //for open video
  void openVideo(String path)
  {
    OpenFilex.open(path);
  }


  // delete by the list index
  void deleteVideo(int index)
  {
    final video = videos[index];
    final file = File(video["path"]);

    if (file.existsSync())
    {
      file.deleteSync();
    }


    if (video["thumbnail"] != null)
    {
      final thumb = File(video["thumbnail"]);

      if (thumb.existsSync())
      {
        thumb.deleteSync();
      }

    }

    videos.removeAt(index);

  }



}