import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/Screen.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.1),
          child: Screen(),
        ),
      ),
    );
  }
}
