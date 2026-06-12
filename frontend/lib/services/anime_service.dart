import 'dart:convert';
import 'package:http/http.dart' as http;

class AnimeService {
  Future<List> fetchCurrentAnime() async {
    // Yeh wala API slider Image ka liya hai
    final response = await http.get(
      Uri.parse("https://api.jikan.moe/v4/seasons/now"),
    );
    final data = jsonDecode(response.body);
    return data["data"].take(10).toList();
  }

  //  yeh wala API Popular Image ka liya hai
  Future<List> fetchPopularAnime(List animeNames) async {
    List popularAnime = [];
    for (var anime in animeNames) {
      final response = await http.get(
        Uri.https("api.jikan.moe", "/v4/anime", {"q": anime}),
      );
      final data = jsonDecode(response.body);
      popularAnime.add(data["data"][0]);
    }
    return popularAnime;
  }

  // yeh wala API Category List ka liya hai 
  Future<List> fetchCategoryAnime(String type) async {
    String url;
    if (type == "tv") {
      url = "https://api.jikan.moe/v4/top/anime?type=tv&filter=airing";
    } else {
      url = "https://api.jikan.moe/v4/top/anime?type=$type";
    }
    final response = await http.get(Uri.parse(url));
    final data = jsonDecode(response.body);
    return data["data"];
  }

  // 
  Future<Map<String, dynamic>> fetchAnimeById(int id) async {
    final response = await http.get(
      Uri.parse("http://10.0.2.2:3000/anime/$id"),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception("Failed to load anime");
  }

  // yeh wala API Detail Page ka liya hai
  Future fetchAnimeInfo(int malId) async {
    final response = await http.get(
      Uri.parse("https://api.jikan.moe/v4/anime/$malId/full"),
    );

    return jsonDecode(response.body)["data"];
  }
}
