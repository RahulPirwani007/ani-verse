import 'package:flutter/material.dart';

class AnimeInfo extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color? bgColor;

  const AnimeInfo({
    super.key,
    required this.icon,
    required this.text,
    this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),

      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(5),
      ),

      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 18),

          SizedBox(width: 5),

          Text(text, style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
