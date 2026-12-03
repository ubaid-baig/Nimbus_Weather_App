import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/view/favorite_screen.dart';
import 'package:weather_app/view/profile_screen.dart';

import '../constants/app_colors.dart';
import 'dashboard_screen.dart';
class NavBarWidget extends StatefulWidget {
  const NavBarWidget({super.key});

  @override
  State<NavBarWidget> createState() => _NavBarWidgetState();
}

class _NavBarWidgetState extends State<NavBarWidget> {

  List<Widget> myScreenList = [DashboardScreen(), FavoriteScreen(), ProfileScreen()];

  int myScreenIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myScreenList[myScreenIndex],

      backgroundColor: AppColors.backgroundLight,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: myScreenIndex,
        onTap: (index) {
          setState(() {
            myScreenIndex = index;
          });
        },
        backgroundColor: AppColors.white,
        selectedItemColor:
        AppColors.primaryBlue,
        unselectedItemColor: AppColors.black54,
        selectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
