import 'package:animeverse/search/anime_search_delegate.dart';
import 'package:flutter/material.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final List animeList;

  const CommonAppBar({super.key, required this.animeList});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(0, 0, 0, 1),
              Color.fromRGBO(18, 0, 36, 1),
              Color.fromRGBO(45, 0, 87, 1),
            ],
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(2),
        child: Container(
          height: 2,
          decoration: const BoxDecoration(
            color: Color.fromRGBO(139, 92, 255, 1),
          ),
        ),
      ),
      title: Image.asset("assets/images/icon.png", height: 40),
      actions: [
        IconButton(
          onPressed: () {
            showSearch(
              context: context,
              delegate: AnimeSearchDelegate(animeList),
            );
          },
          icon: const Icon(Icons.search, color: Colors.white),
        ),
      ],
    );
  }
}
