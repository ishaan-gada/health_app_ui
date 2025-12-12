import 'package:flutter/material.dart';

class ChallengeWidget extends StatelessWidget {
  final Color bgColor, iconColor, textColor;
  final IconData icon;
  final String title;

  const ChallengeWidget({
    super.key,
    required this.bgColor,
    required this.iconColor,
    required this.textColor,
    required this.icon,
    required this.title,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      width: 115,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            right: 0,
            child: Icon(icon, color: iconColor, size: 90),
          ),
          Positioned(
            bottom: 10,
            left: 6,
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
