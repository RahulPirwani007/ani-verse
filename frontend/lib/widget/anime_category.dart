import 'package:flutter/material.dart';

class AnimeCategory extends StatelessWidget {
  final IconData icon;
  final String buttonText;
  final bool isSelected;
  final VoidCallback onTap;
  const AnimeCategory({
    super.key,
    required this.icon,
    required this.buttonText,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 135,
      child: ChoiceChip(
        label: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.blue : Colors.white,
              size: 16,
            ),
            SizedBox(width: 6),
            Text(
              buttonText,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16,
                color: isSelected
                    ? Color.fromARGB(255, 4, 106, 249)
                    : Colors.white,
              ),
            ),
          ],
        ),
        selected: isSelected,
        onSelected: (_) {
          onTap();
        },
        backgroundColor: Colors.black,
        selectedColor: Colors.black,
        showCheckmark: false,
        side: BorderSide(width: 1.5, color: Color.fromARGB(255, 4, 106, 249)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
