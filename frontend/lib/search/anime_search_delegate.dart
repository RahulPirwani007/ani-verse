import 'package:animeverse/pages/anime_detail_page.dart';
import 'package:animeverse/pages/anime_info_page.dart';
import 'package:flutter/material.dart';

class AnimeSearchDelegate extends SearchDelegate {
  final List animeList;

  AnimeSearchDelegate(this.animeList);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return buildSuggestions(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.trim().isEmpty) {
      return Container(color: Colors.black);
    }

    final suggestions = animeList.where((anime) {
      final title = (anime["title_english"] ?? anime["title"] ?? "")
          .toString()
          .toLowerCase();

      return title.contains(query.toLowerCase());
    }).toList();

    return Container(
      color: Colors.black,
      child: ListView.builder(
        itemCount: suggestions.length,
        itemBuilder: (context, index) {
          final anime = suggestions[index];

          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                anime["images"]["jpg"]["image_url"],
                width: 50,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),

            title: Text(
              anime["title_english"] ?? anime["title"],
              style: const TextStyle(color: Colors.white),
            ),

            onTap: () {
              final title = anime["title_english"] ?? anime["title"];

              final Map<String, int> playableAnime = {
                "Dragon Ball Z": 1,
                "Naruto": 2,
              };

              final animeId = playableAnime[title];

              if (animeId != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AnimeDetailPage(animeId: animeId),
                  ),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AnimeInfoPage(malId: anime["mal_id"]),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }

  @override
  ThemeData appBarTheme(BuildContext context) {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: Colors.black,
      appBarTheme: const AppBarTheme(backgroundColor: Colors.black),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.white54),
      ),
    );
  }
}
