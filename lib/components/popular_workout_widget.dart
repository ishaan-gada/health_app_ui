import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:health_app/constants.dart';

class PopularWorkoutWidget extends StatelessWidget {
  final String path, title, cal, mins;

  const PopularWorkoutWidget({
    super.key,
    required this.path,
    required this.title,
    required this.cal,
    required this.mins,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: [
              ThemeColors.black.color.withAlpha(180),
              Colors.transparent,
            ],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Text(
                  title,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: ThemeColors.neutral1.color,
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                  decoration: BoxDecoration(
                    color: ThemeColors.neutral1.color.withAlpha(200),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Row(
                      spacing: 4,
                      children: [
                        Icon(Icons.local_fire_department_outlined),
                        Text(
                          "$cal Kcal",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                  decoration: BoxDecoration(
                    color: ThemeColors.neutral1.color.withAlpha(200),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Row(
                      spacing: 4,
                      children: [
                        Icon(Icons.timer_outlined),
                        Text(
                          "$mins Min",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 75),
            Container(
              height: 38,
              width: 38,
              decoration: BoxDecoration(
                color: ThemeColors.lime.color,
                borderRadius: BorderRadius.circular(32),
              ),
              child: Center(
                child: Icon(
                  Icons.play_arrow,
                  color: ThemeColors.slateGreen900.color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
