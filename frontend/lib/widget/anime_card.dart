import 'package:flutter/material.dart';
import 'package:animeverse/pages/anime_detail_page.dart';
import 'package:animeverse/pages/anime_info_page.dart';

class AnimeCard extends StatelessWidget {
  final dynamic anime;

  const AnimeCard({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final title = anime["title_english"] ?? anime["title"];

        // Playable anime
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
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(left: 15),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  anime["images"]["jpg"]["large_image_url"],
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              anime["title_english"] ?? anime["title"],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
