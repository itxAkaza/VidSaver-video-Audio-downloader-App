


class UrlHelper {

  static String getPlatformFromUrl(String url) {
    try {

      Uri uri = Uri.parse(url);

      if (uri.host.contains("facebook.com") || uri.host.contains("fb.watch"))
      {
        return "facebook";
      }
      else if (uri.host.contains("instagram.com"))
      {
        return "instagram";
      }
      else if (uri.host.contains("youtube.com") || uri.host.contains("youtu.be"))
      {
        return "youtube";
      } else
      {
        return "unknown";
      }

    }
    catch (e)
    {
      return "invalid";
    }

  }

  static String? extractYouTubeVideoId(String url)
  {
    final RegExp regExp = RegExp(
      r'^.*(?:(?:youtu\.be\/|v\/|vi\/|u\/\w\/|embed\/|shorts\/)|(?:(?:watch)?\?v(?:i)?=|\&v(?:i)?=))([^#\&\?]*).*',
      caseSensitive: false,
    );

    final match = regExp.firstMatch(url);
    String? videoId = match?.group(1);
    return (videoId != null && videoId.length == 11) ? videoId : null;
  }


  static String getShortTitle(String title)
  {

    String cleaned = title.replaceAll(RegExp(r'[^\w\s]+'), "");
    List<String> words = cleaned.split(" ");
    if (words.length > 3)
    {
      words = words.sublist(0, 3);
    }
    return words.join("_"); // joined with underscore for file safety
  }

}
