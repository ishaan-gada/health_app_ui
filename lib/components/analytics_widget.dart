import 'package:flutter/material.dart';

class AnalyticsWidget extends StatelessWidget {
  final Color bgColor, iconColor, iconBgColor, textColor, imageBgColor;
  final String path, title;
  final double height, width, imageHeight, imageWidth, spacing;
  final IconData icon;

  const AnalyticsWidget({
    super.key,
    required this.bgColor,
    required this.iconColor,
    required this.iconBgColor,
    required this.textColor,
    required this.path,
    required this.title,
    required this.height,
    required this.width,
    required this.icon,
    required this.imageHeight,
    required this.imageWidth,
    this.imageBgColor = Colors.transparent,
    this.spacing = 12,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: bgColor,
      ),
      child: Column(
        spacing: spacing,
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Container(
              height: 28,
              width: 28,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(3),
              ),
              child: Center(child: Icon(icon, color: iconColor)),
            ),
            title: Text(
              title,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ),
          Container(
            height: imageHeight,
            width: imageWidth,
            decoration: BoxDecoration(
              color: imageBgColor,
              borderRadius: BorderRadius.circular(7),
              image: DecorationImage(
                image: AssetImage(path),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
