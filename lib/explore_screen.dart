import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/ComestSearchBar.dart';
import 'package:flutter_application_3/custom_widgets/Screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.1),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 8.1),
                Center(
                  child: Text(
                    "Find Products",
                    style: TextStyle(
                      fontWeight: FontWeight(600),
                      fontSize: 20,
                      color: Color(0xff181725),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                ComestSearchBar(),
                SizedBox(height: 20),

                Column(
                  children: [
                    SizedBox(
                      height: 800,
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          mainAxisSpacing: 15,
                          crossAxisSpacing: 15,
                          childAspectRatio: 0.15,
                        ),
                        itemCount: 1,
                        itemBuilder: (context, index) => Screen(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
