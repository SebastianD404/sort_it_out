import 'package:flutter/material.dart';

import 'app_routes.dart';

class PhoneNavigationBar extends StatelessWidget {
  const PhoneNavigationBar({
    required this.currentIndex,
    super.key,
  });

  final int currentIndex;

  void _goToRoute(BuildContext context, int index) {
    if (index == currentIndex) {
      return;
    }

    const List<String> routes = <String>[
      AppRoutes.home,
      AppRoutes.guide,
      AppRoutes.leaderboard,
      AppRoutes.settings,
      AppRoutes.about,
    ];

    Navigator.of(context).pushNamedAndRemoveUntil(
      routes[index],
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Color(0xFFE0E0E0)),
          ),
        ),
        child: NavigationBar(
          height: 70,
          selectedIndex: currentIndex,
          onDestinationSelected: (int index) => _goToRoute(context, index),
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFE3F3DE),
          destinations: const <NavigationDestination>[
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: 'Guide',
            ),
            NavigationDestination(
              icon: Icon(Icons.leaderboard_outlined),
              selectedIcon: Icon(Icons.leaderboard),
              label: 'Leaders',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
            NavigationDestination(
              icon: Icon(Icons.info_outline),
              selectedIcon: Icon(Icons.info),
              label: 'About',
            ),
          ],
        ),
      ),
    );
  }
}