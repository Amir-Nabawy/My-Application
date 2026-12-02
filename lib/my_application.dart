import 'package:flutter/material.dart';
import 'package:flutter_application_3/bottom_nav_bar.dart';
import 'package:flutter_application_3/explore_screen.dart';
import 'package:flutter_application_3/favorurite.dart';
import 'package:flutter_application_3/home_Screen.dart';
// ignore: unused_import
import 'package:flutter_application_3/login_screen.dart';
import 'package:flutter_application_3/menu.dart';

class MyApplication extends StatelessWidget {
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: //Favorurite(),
          BottomNavBar(),
      //ExploreScreen(),
      //Account(),
      // Loginscreen(),
      // HomeScreen(),
      //SignUpScreen(),
    );
  }
}
