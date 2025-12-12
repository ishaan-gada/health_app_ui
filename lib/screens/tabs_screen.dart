import 'package:flutter/material.dart';
import 'package:health_app/constants.dart';
import 'package:health_app/screens/analytics_screen.dart';
import 'package:health_app/screens/explore_screen.dart';
import 'package:health_app/screens/home_screen.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedTab = 0;
  final PageController _pageController = PageController();

  void _onTabSelected(int index) {
    setState(() {
      _selectedTab = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _selectedTab = index;
              });
            },
            children: [HomeScreen(), ExploreScreen(), AnalyticsScreen()],
          ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Row(
                  spacing: 20,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TabItem(
                      icon: Icons.home,
                      title: 'Home',
                      isSelected: _selectedTab == 0,
                      onTap: () => _onTabSelected(0),
                    ),
                    TabItem(
                      icon: Icons.rocket_launch_outlined,
                      title: 'Explore',
                      isSelected: _selectedTab == 1,
                      onTap: () => _onTabSelected(1),
                    ),
                    TabItem(
                      icon: Icons.analytics,
                      title: 'Analytics',
                      isSelected: _selectedTab == 2,
                      onTap: () => _onTabSelected(2),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TabItem extends StatelessWidget {
  const TabItem({
    super.key,
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected ? ThemeColors.lime.color : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? ThemeColors.slateGreen900.color
                  : ThemeColors.neutral1.color,
            ),
            if (isSelected)
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Text(
                  title,
                  style: TextStyle(color: ThemeColors.slateGreen900.color),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
