import 'dart:convert';
import 'package:animeverse/widget/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:animeverse/pages/video_player_page.dart';
import 'package:animeverse/services/anime_service.dart';

class AnimeDetailPage extends StatefulWidget {
  final int animeId;

  const AnimeDetailPage({super.key, required this.animeId});

  @override
  State<AnimeDetailPage> createState() => _AnimeDetailPageState();
}

class _AnimeDetailPageState extends State<AnimeDetailPage> {
  Map<String, dynamic>? animeData;
  Map<String, dynamic>? animeInfo;

  @override
  void initState() {
    super.initState();
    loadAnime();
  }

  Future<void> loadAnime() async {
    final response = await http.get(
      Uri.parse("http://10.0.2.2:3000/anime/${widget.animeId}"),
    );

    animeData = jsonDecode(response.body);

    animeInfo = await AnimeService().fetchAnimeInfo(animeData!["malId"]);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (animeData == null || animeInfo == null) {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // img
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
                  // Title
                  Text(
                    animeInfo!["title_english"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Episodes + Score
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 233, 30, 189),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          "${animeInfo!["episodes"] ?? "?"} Episodes",
                          style: TextStyle(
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

                  const SizedBox(height: 24),

                  const Text(
                    "Episodes",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: animeData!["episodes"].length,
                    itemBuilder: (context, index) {
                      final episode = animeData!["episodes"][index];

                      return Card(
                        color: Colors.grey.shade900,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: const Icon(
                            Icons.play_circle_fill,
                            color: Colors.orange,
                            size: 35,
                          ),
                          title: Text(
                            episode["title"],
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            "Episode ${episode["episodeNumber"]}",
                            style: const TextStyle(color: Colors.white70),
                          ),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white54,
                            size: 16,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => VideoPlayerPage(
                                  videoUrl: episode["videoUrl"],
                                  title: episode["title"],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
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
