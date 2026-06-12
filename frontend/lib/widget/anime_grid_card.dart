import 'package:animeverse/pages/anime_detail_page.dart';
import 'package:animeverse/pages/anime_info_page.dart';
import 'package:flutter/material.dart';

class AnimeGridCard extends StatelessWidget {
  final Map animeData;

  const AnimeGridCard({super.key, required this.animeData});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.400),
            blurRadius: 10,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: GestureDetector(
          onTap: () {
            final title = animeData["title_english"] ?? animeData["title"];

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
                  builder: (_) => AnimeInfoPage(malId: animeData["mal_id"]),
                ),
              );
            }
          },
          child: Stack(
            children: [
              // IMAGE
              Positioned.fill(
                child: Image.network(
                  animeData["images"]["jpg"]["image_url"],
                  fit: BoxFit.cover,
                ),
              ),

              // GRADIENT
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        const Color.fromRGBO(0, 0, 0, 0.200),
                        const Color.fromRGBO(0, 0, 0, 0.800),
                      ],
                    ),
                  ),
                ),
              ),

              // SCORE
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.star, color: Colors.white, size: 14),

                      SizedBox(width: 4),

                      Text(
                        animeData["score"]?.toString() ?? "N/A",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // TITLE + EPISODES
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      animeData["title_english"] ?? animeData["title"],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),

                    SizedBox(height: 6),

                    Row(
                      children: [
                        Icon(
                          Icons.play_circle_fill,
                          color: Colors.red,
                          size: 16,
                        ),

                        SizedBox(width: 5),

                        Text(
                          "${animeData["episodes"] ?? "?"} Episodes",
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
