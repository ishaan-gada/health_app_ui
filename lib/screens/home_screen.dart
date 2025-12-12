import 'package:flutter/material.dart';
import 'package:health_app/components/popular_workout_widget.dart';
import 'package:health_app/components/today_workout_widget.dart';
import 'package:health_app/constants.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final TextEditingController _searchController = TextEditingController();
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
                Text(
                  "Good Morning🔥",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.start,
                ),
                const SizedBox(height: 3),
                Text(
                  "Ishaan Gada",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  onTapAlwaysCalled: true,
                  onChanged: (value) {},
                  onTap: () {},
                  style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                  controller: _searchController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.search,
                      color: ThemeColors.neutral3.color,
                      size: 20,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 0,
                      vertical: 10,
                    ),
                    hintText: 'Search',
                    hintStyle: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: ThemeColors.neutral3.color,
                    ),
                    border: const OutlineInputBorder(),
                    filled: true,
                    fillColor: ThemeColors.neutral1.color,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.transparent,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: ThemeColors.neutral1.color,
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: ThemeColors.red.color,
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  "Popular Workouts",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      PopularWorkoutWidget(
                        path: AppImages.homeSide1.path,
                        title: 'Lower Body\nTraining',
                        cal: '500',
                        mins: '50',
                      ),
                      const SizedBox(width: 20),
                      PopularWorkoutWidget(
                        path: AppImages.homeSide2.path,
                        title: 'Hand\nTraining',
                        cal: '600',
                        mins: '40',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  "Today Plan",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.5,
                  width: double.infinity,
                  child: ListView(
                    children: [
                      TodayWorkoutWidget(
                        path: AppImages.homeLong1.path,
                        level: 'Intermediate',
                        title: 'Push Up',
                        rep: '100 Push Up a day',
                        percentage: 45,
                      ),
                      const SizedBox(height: 20),
                      TodayWorkoutWidget(
                        path: AppImages.homeLong2.path,
                        level: 'Beginner',
                        title: 'Sit Up',
                        rep: '20 Sit Up a day',
                        percentage: 70,
                      ),
                      const SizedBox(height: 20),
                      TodayWorkoutWidget(
                        path: AppImages.homeLong3.path,
                        level: 'Beginner',
                        title: 'Knee Push Up',
                        rep: '20 Push Up a day',
                        percentage: 65,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
