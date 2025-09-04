
class AppUrl{

  static const String youtubeAudioBase = "https://youtube-mp4-mp3-downloader.p.rapidapi.com";
  static const String youtubeBase = "https://fast-youtube-mp4-mp3-downloader.p.rapidapi.com";
  static const String instagramBase = "https://instagram-post-reels-stories-downloader-api.p.rapidapi.com";
  static const String facebookBase = "https://facebook-video-downloader9.p.rapidapi.com";
  static const String key="go to https://rapidapi.com/developer/dashboard and get the key";

  //--------for yt extra credit---------------

  static Map<String, String> youtubeAudioHeader = {
    "X-RapidAPI-Key": key,
    "X-RapidAPI-Host": "youtube-mp4-mp3-downloader.p.rapidapi.com",
  };

  static Map<String, String> youtubeHeader = {
    "X-RapidAPI-Key": key,
    "X-RapidAPI-Host": "fast-youtube-mp4-mp3-downloader.p.rapidapi.com",
  };

  static Map<String, String> youtubeHeaderPost = {
    "X-RapidAPI-Key": key,
    "X-RapidAPI-Host": "fast-youtube-mp4-mp3-downloader.p.rapidapi.com",
    "Content-Type":"application/json"
  };


  static Map<String, String> instagramHeader = {
    "X-RapidAPI-Key": key,
    "X-RapidAPI-Host": "instagram-post-reels-stories-downloader-api.p.rapidapi.com",
  };

  static Map<String, String> facebookHeader = {
    "X-RapidAPI-Key": key,
    "X-RapidAPI-Host": "facebook-video-downloader9.p.rapidapi.com",
  };

  static String youtubeAudioUrl(String ytId) => '$youtubeBase/api/v1/download?format=m4a&id=$ytId@audioQuality=300&addInfo=false';
  static String youtubeAudio2Url(String progressId) => '$youtubeBase/api/v1/progress?id=$progressId';

  static String youtubeUrl = '$youtubeBase/download';
  static String youtube2Url(String jobId) => '$youtubeBase/$jobId';


  static String facebookUrl(String fbUrl) => '$facebookBase/api/v1/videos/download?url=$fbUrl';
  static String  instagramUrl(String igUrl) => '$instagramBase/instagram/?url=$igUrl';


}