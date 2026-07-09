import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/pages/home/home_page.dart';
import 'package:travel_app/pages/home/my_trip_page.dart';
import 'package:travel_app/pages/home/saved_page.dart';
import 'package:travel_app/pages/home/settings_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  List<Widget> pages = [
    HomePage(),
    MyTripScreen(),
    SavedPage(),
    SettingsPage(),
  ];

  void onTap(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home".tr()),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: "My Trip".tr(),
          ),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Saved".tr()),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings".tr(),
          ),
        ],
      ),
    );
  }
}
