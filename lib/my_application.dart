import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:flutter_application_3/login_screen.dart';
import 'package:flutter_application_3/splashScreen.dart';

class MyApplication extends StatelessWidget {
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
