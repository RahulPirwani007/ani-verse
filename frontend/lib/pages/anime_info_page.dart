import 'package:animeverse/widget/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:animeverse/services/anime_service.dart';

class AnimeInfoPage extends StatefulWidget {
  final int malId;

  const AnimeInfoPage({super.key, required this.malId});

  @override
  State<AnimeInfoPage> createState() => _AnimeInfoPageState();
}

class _AnimeInfoPageState extends State<AnimeInfoPage> {
  Map<String, dynamic>? animeInfo;

  Future<void> loadAnime() async {
    animeInfo = await AnimeService().fetchAnimeInfo(widget.malId);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadAnime();
  }

  @override
  Widget build(BuildContext context) {
    if (animeInfo == null) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CommonAppBar(animeList: [],),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ANIME IMAGE
            Image.network(
              animeInfo!["images"]["jpg"]["large_image_url"],
              height: 300,
              width: double.infinity,
              fit: BoxFit.fill,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TITLE
                  Text(
                    animeInfo!["title_english"] ?? animeInfo!["title"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // EPISODES + SCORE
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 233, 30, 189),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          "${animeInfo!["episodes"] ?? "?"} Episodes",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      const Icon(Icons.star, color: Colors.amber, size: 18),

                      const SizedBox(width: 4),

                      Text(
                        "${animeInfo!["score"] ?? "N/A"}",
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // summary
                  Text(
                    animeInfo!["synopsis"] ?? "No description available.",
                    style: const TextStyle(color: Colors.white70, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
