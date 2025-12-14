import 'package:flutter/material.dart';

import 'favorite/favorites_screen.dart';
import 'home/home_screen.dart';
import 'profile/profile_screen.dart';


class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;

  final _screens = const [
    HomeScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
                backgroundColor: Color(0xff1e4262),

        // type: BottomNavigationBarType.shifting,
// fixedColor : Color(0xff1e4262),
        currentIndex: _currentIndex,
        selectedItemColor: Color(0xfff6cd21),
        selectedFontSize: 16,
        unselectedItemColor: Colors.white,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home , size: 30,), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite , size: 30), label: 'المفضلة'),
          BottomNavigationBarItem(icon: Icon(Icons.person , size: 30), label: 'الملف الشخصي'),
        ],
      ),
    );
  }
}
