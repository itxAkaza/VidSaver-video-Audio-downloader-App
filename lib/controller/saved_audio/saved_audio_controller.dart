import 'dart:io';
import 'package:get/get.dart';
import 'package:open_filex/open_filex.dart';

class SavedAudioController extends GetxController {
  var audios = <Map<String, dynamic>>[].obs; // list of audio files
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadAudios();
  }

  Future<void> loadAudios() async
  {

    isLoading(true);
    final dir = Directory("/storage/emulated/0/Download/VidSaver/Audio");
    if (await dir.exists())
    {
      final files = dir.listSync().where((f) => f.path.endsWith(".m4a")).toList();

      audios.clear();

      for (var file in files)
      {
        audios.add({
          "path": file.path,
          "name": file.uri.pathSegments.last,
        });
      }
    }

    isLoading(false);

  }

  void openAudio(String path)
  {
    OpenFilex.open(path);
  }

  Future<void> deleteAudio(int index) async
  {
    final file = File(audios[index]["path"]);
    if (await file.exists())
    {
      await file.delete();
    }

    audios.removeAt(index);

  }

}
