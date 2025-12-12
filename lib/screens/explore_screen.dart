import 'package:flutter/material.dart';
import 'package:health_app/components/challenge_widget.dart';
import 'package:health_app/components/explore_workout_widget.dart';
import 'package:health_app/constants.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.lightgrey.color,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //banner
                Container(
                  height: 190,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    image: DecorationImage(
                      image: AssetImage(AppImages.banner.path),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    padding: EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: LinearGradient(
                        colors: [
                          ThemeColors.black.color.withAlpha(200),
                          ThemeColors.black.color.withAlpha(150),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Best Quarantine\nWorkout',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: ThemeColors.neutral1.color,
                            fontWeight: FontWeight.w600,
                            fontSize: 24,
                          ),
                        ),
                        // const SizedBox(height: 14),
                        Text(
                          'See more >',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: ThemeColors.lime.color,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                //Best for you
                Text(
                  "Best for you",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 16),

                SizedBox(
                  height: 195,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 10,
                        children: [
                          ExploreWorkoutWidget(
                            path: AppImages.expGrid1.path,
                            mins: "10",
                            level: 'Beginner',
                            title: "Belly fat burner",
                          ),
                          ExploreWorkoutWidget(
                            path: AppImages.expGrid3.path,
                            mins: "5",
                            level: 'Expert',
                            title: "Plank",
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 10,
                        children: [
                          ExploreWorkoutWidget(
                            path: AppImages.expGrid2.path,
                            mins: "10",
                            level: 'Beginner',
                            title: "Lose Fat",
                          ),
                          ExploreWorkoutWidget(
                            path: AppImages.expGrid4.path,
                            mins: "30",
                            level: 'Intermediate',
                            title: "Build Biceps",
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                //Challenges
                Text(
                  "Challenge",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 115,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ChallengeWidget(
                        bgColor: ThemeColors.lime500.color.withAlpha(230),
                        iconColor: ThemeColors.neutral1.color.withAlpha(150),
                        textColor: ThemeColors.black.color,
                        icon: Icons.local_fire_department_outlined,
                        title: 'Plank\nChallenge',
                      ),
                      const SizedBox(width: 16),
                      ChallengeWidget(
                        bgColor: ThemeColors.black.color.withAlpha(230),
                        iconColor: ThemeColors.neutral2.color.withAlpha(150),
                        textColor: ThemeColors.neutral1.color,
                        icon: Icons.directions_run_outlined,
                        title: 'Sprint\nChallenge',
                      ),
                      const SizedBox(width: 16),
                      ChallengeWidget(
                        bgColor: ThemeColors.neutral1.color.withAlpha(230),
                        iconColor: ThemeColors.lime.color.withAlpha(150),
                        textColor: ThemeColors.black.color,
                        icon: Icons.local_drink_outlined,
                        title: 'Squat\nChallenge',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                //Best for you
                Text(
                  "Fast Warmup",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 95,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ExploreWorkoutWidget(
                        path: AppImages.expSide1.path,
                        mins: "10",
                        level: "Beginner",
                        title: "Leg exercises",
                      ),
                      const SizedBox(width: 16),
                      ExploreWorkoutWidget(
                        path: AppImages.expSide2.path,
                        mins: "5",
                        level: "Beginner",
                        title: "Back Lunges",
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
