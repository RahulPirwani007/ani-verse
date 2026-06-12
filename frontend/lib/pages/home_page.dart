import 'package:animeverse/widget/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:animeverse/services/anime_service.dart';
import 'package:animeverse/widget/anime_category.dart';
import 'package:animeverse/widget/anime_grid_card.dart';
import 'package:animeverse/widget/hero_slider.dart';
import 'package:animeverse/widget/popular_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List animeList = [];
  List popularList = [];
  List categoryAnime = [];
  String selectedCategory = "tv";
  List animeName = [
    "Dragon Ball Z",
    "Naruto",
    "One Piece",
    "Bleach",
    "Demon Slayer",
    "Attack on Titan",
    "Death Note",
    "Jujutsu Kaisen",
    "Chainsaw Man",
    "Solo Leveling",
  ];

  Future<void> loadAnime() async {
    animeList = await AnimeService().fetchCurrentAnime();
    popularList = await AnimeService().fetchPopularAnime(animeName);
    setState(() {});
  }

  Future<void> loadCategoryAnime(String type) async {
    categoryAnime = await AnimeService().fetchCategoryAnime(type);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadAnime();
    loadCategoryAnime("tv");
  }

  void changeCategory(String category) async {
    setState(() {
      selectedCategory = category;
    });
    switch (category) {
      case "tv":
        await loadCategoryAnime("tv");
        break;
      case "movie":
        await loadCategoryAnime("movie");
        break;
      case "ova":
        await loadCategoryAnime("ova");
        break;
      case "special":
        await loadCategoryAnime("special");
        break;
      default:
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CommonAppBar(
        animeList: [...animeList, ...popularList, ...categoryAnime],
      ),
      body: animeList.isEmpty || popularList.isEmpty
          ? Center(child: CircularProgressIndicator(color: Colors.white))
          : SingleChildScrollView(
              child: Column(
                children: [
                  // HERO SLIDER
                  HeroSlider(animeTitle: animeList),
                  SizedBox(height: 25),
                  // POPULAR SECTION
                  PopularSection(popularAnime: popularList),
                  SizedBox(height: 30),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        AnimeCategory(
                          icon: Icons.local_fire_department,
                          buttonText: "Top Airing",
                          isSelected: selectedCategory == "tv",
                          onTap: () => changeCategory("tv"),
                        ),
                        SizedBox(width: 12),
                        AnimeCategory(
                          icon: Icons.movie_creation_outlined,
                          buttonText: "Movie",
                          isSelected: selectedCategory == "movie",
                          onTap: () => changeCategory("movie"),
                        ),
                        SizedBox(width: 12),
                        AnimeCategory(
                          icon: Icons.video_library,
                          buttonText: "OVA",
                          isSelected: selectedCategory == "ova",
                          onTap: () => changeCategory("ova"),
                        ),
                        SizedBox(width: 12),
                        AnimeCategory(
                          icon: Icons.star,
                          buttonText: "Special",
                          isSelected: selectedCategory == "special",
                          onTap: () => changeCategory("special"),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 8,
                      vertical: 12,
                    ),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: categoryAnime.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.60,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                      ),
                      itemBuilder: (context, index) {
                        final anime = categoryAnime[index];
                        return AnimeGridCard(animeData: anime);
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
