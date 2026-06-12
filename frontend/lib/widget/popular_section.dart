import 'package:flutter/material.dart';
import 'package:animeverse/pages/viewall_page.dart';
import 'anime_card.dart';

class PopularSection extends StatelessWidget {
  final List popularAnime;

  const PopularSection({super.key, required this.popularAnime});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Popular Anime",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ViewAllPage(infoList: popularAnime),
                    ),
                  );
                },
                child: Text(
                  "View All >",
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    decorationThickness: 2,
                    decorationColor: Color.fromARGB(255, 154, 1, 255),
                    color: Color.fromARGB(255, 154, 1, 255),
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 15),

        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: popularAnime.length,
            itemBuilder: (_, index) {
              return AnimeCard(anime: popularAnime[index]);
            },
          ),
        ),
      ],
    );
  }
}
