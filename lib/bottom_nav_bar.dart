import 'package:flutter/material.dart';
import 'package:flutter_application_3/account.dart';
import 'package:flutter_application_3/explore_screen.dart';
import 'package:flutter_application_3/favorurite.dart';
import 'package:flutter_application_3/home_Screen.dart';
import 'package:flutter_application_3/login_screen.dart';
import 'package:flutter_application_3/my_cart.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currnetIndex = 0;
  List<Widget> screen =[
     HomeScreen() ,
     ExploreScreen(),
     MyCart(),
    Favorurite(),
      Account(),
  ] ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[currnetIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            currnetIndex = index;
          });
        },
        currentIndex: currnetIndex,
        selectedItemColor: Color(0xff53B175),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.store_mall_directory_rounded),
            label: " Shop",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.manage_search),
            label: " Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: " Favourite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: " Account",
          ),
        ],
      ),
    );
  }
}
