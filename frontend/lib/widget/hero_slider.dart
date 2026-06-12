import 'package:animeverse/pages/anime_detail_page.dart';
import 'package:animeverse/pages/anime_info_page.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:animeverse/widget/anime_info.dart';
import 'package:animeverse/widget/arrow_button.dart';

class HeroSlider extends StatefulWidget {
  final List animeTitle;
  const HeroSlider({super.key, required this.animeTitle});
  @override
  State<HeroSlider> createState() => _HeroSliderState();
}

class _HeroSliderState extends State<HeroSlider> {
  final CarouselSliderController controller = CarouselSliderController();
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CarouselSlider.builder(
            carouselController: controller,
            itemCount: widget.animeTitle.length,
            itemBuilder: (_, index, _) {
              final animeScrener = widget.animeTitle[index];
              return SizedBox(
                width: double.infinity,
                child: GestureDetector(
                  onTap: () {
                    final title =
                        animeScrener["title_english"] ?? animeScrener["title"];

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
                          builder: (_) =>
                              AnimeInfoPage(malId: animeScrener["mal_id"]),
                        ),
                      );
                    }
                  },
                  child: Stack(
                    children: [
                      // IMAGE
                      Positioned.fill(
                        child: Image.network(
                          animeScrener["images"]["jpg"]["large_image_url"],
                          fit: BoxFit.fill,
                        ),
                      ),
                      // GRADIENT
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              const Color.fromRGBO(0, 0, 0, 0.800),
                            ],
                          ),
                        ),
                      ),
                      // ANIME INFO
                      Positioned(
                        bottom: 70,
                        left: 15,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 250,
                              child: Text(
                                animeScrener["title_english"] ??
                                    animeScrener["title"],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                AnimeInfo(
                                  icon: Icons.play_circle,
                                  text: animeScrener["type"],
                                ),
                                SizedBox(width: 10),
                                AnimeInfo(
                                  icon: Icons.watch_later,
                                  text:
                                      "${animeScrener["duration"]?.split(" ").first}m",
                                ),
                                SizedBox(width: 10),
                                AnimeInfo(
                                  icon: Icons.closed_caption,
                                  text: animeScrener["episodes"] != null
                                      ? "${animeScrener["episodes"]} EP"
                                      : "? EP",
                                  bgColor: Colors.green,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              viewportFraction: 1,
              height: 400,
              onPageChanged: (index, reason) {
                setState(() {
                  currentIndex = index;
                });
              },
            ),
          ),
          // LEFT BUTTON
          Positioned(
            left: 10,
            child: ArrowButton(
              icon: Icons.arrow_back_ios,
              onTap: () {
                controller.previousPage();
              },
            ),
          ),
          // RIGHT BUTTON
          Positioned(
            right: 10,
            child: ArrowButton(
              icon: Icons.arrow_forward_ios,
              onTap: () {
                controller.nextPage();
              },
            ),
          ),
          // DOT INDICATOR
          Positioned(
            bottom: 20,
            child: Row(
              children: widget.animeTitle.asMap().entries.map((e) {
                return GestureDetector(
                  onTap: () {
                    controller.animateToPage(e.key);
                  },
                  child: Container(
                    height: 12,
                    width: 12,
                    margin: EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      color: currentIndex == e.key
                          ? Colors.white
                          : Color.fromARGB(53, 255, 255, 255),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
