import 'package:benove_mobile/bottom/bottom_profile.dart';
import 'package:benove_mobile/bottom/bottom_home.dart';
import 'package:benove_mobile/bottom/bottom_listing.dart';
import 'package:benove_mobile/bottom/bottom_search.dart';
import 'package:benove_mobile/database/service.dart';
import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  AuthServices authServices = AuthServices();
  int index = 0;
  final screens =[
    BottomHomePage(),
    BottomSearchPage(),
    BottomSellPage(),
    BottomProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens.elementAt(index),
      bottomNavigationBar: SalomonBottomBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.orange,
       onTap: (p0) {
         setState(() {
           index = p0;
         });
       },
      currentIndex: index,
      items: [
        SalomonBottomBarItem(icon: Icon(Icons.home), title: Text('Home')),
        SalomonBottomBarItem(icon: Icon(Icons.search), title: Text('Search')),
        SalomonBottomBarItem(icon: Icon(Icons.list_alt), title: Text('Listing')),
        SalomonBottomBarItem(icon: Icon(Icons.person), title: Text('Profile')),
      ],
      ),
    );
  }
}
