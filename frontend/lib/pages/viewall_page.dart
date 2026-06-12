import 'package:animeverse/pages/anime_detail_page.dart';
import 'package:animeverse/pages/anime_info_page.dart';
import 'package:animeverse/widget/common_app_bar.dart';
import 'package:flutter/material.dart';

class ViewAllPage extends StatelessWidget {
  final List infoList;

  const ViewAllPage({super.key, required this.infoList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CommonAppBar(animeList: [...infoList]),
      body: GridView.builder(
        padding: EdgeInsets.all(15),
        itemCount: infoList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 0.65,
        ),
        itemBuilder: (_, index) {
          final anime = infoList[index];
          return GestureDetector(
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

                SizedBox(height: 8),

                Text(
                  anime["title_english"] ?? anime["title"],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
