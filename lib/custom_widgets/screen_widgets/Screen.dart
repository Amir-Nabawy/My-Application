import 'package:flutter/material.dart';
import 'package:flutter_application_3/beverages.dart';
import 'package:flutter_application_3/custom_widgets/Snakmenu.dart';
import 'package:flutter_application_3/search_egg.dart';

class Screen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Snakmenu(
              color: Color(0xFFA7D9B5),
              onColor: Color(0xFFEAF7EE),
              image: "assets/vagatabols.png",
              text: "Frash Fruits\n & Vegetable",
            ),
            SizedBox(width: 15),
            Snakmenu(
              color: Color(0xFFF7C99B),
              onColor: Color(0xFFFFF3E6),
              image: "assets/oil.png",
              text: "Cooking Oil \n    & Ghee",
            ),
          ],
        ),

        SizedBox(height: 15),
        Row(
          children: [
            Snakmenu(
              color: Color.fromARGB(255, 201, 144, 132),
              onColor: Color(0xffF7A593),
              image: "assets/meet.png",
              text: "Meat & Fish",
            ),
            SizedBox(width: 15),
            Snakmenu(
              color: Color.fromARGB(255, 210, 157, 230),
              onColor: Color(0xffD3B0E0),
              image: "assets/Bakery.png",
              text: "Bakery & Snacks",
            ),
          ],
        ),
        SizedBox(height: 15),
        Row(
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ScreenEgg();
                    },
                  ),
                );
              },
              child: Snakmenu(
                color: Color(0xFFF3DFA2),
                onColor: Color(0xFFFFF9E3),
                image: "assets/eggs.png",
                text: "Dairy & Eggs",
              ),
            ),
            SizedBox(width: 15),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return Beverages();
                    },
                  ),
                );
              },
              child: Snakmenu(
                color: Color(0xFFB8DDF2),
                onColor: Color(0xFFEBF5FB),
                image: "assets/pepsi.png",
                text: "Beverages",
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        Row(
          children: [
            Snakmenu(
              color: Color.fromARGB(255, 210, 157, 230),
              onColor: Color(0xffD3B0E0),
              image: "assets/Bakery.png",
              text: "Bakery & Snacks",
            ),
            SizedBox(width: 15),
            Snakmenu(
              color: Color.fromARGB(255, 201, 144, 132),
              onColor: Color(0xffF7A593),
              image: "assets/meet.png",
              text: "Meat & Fish",
            ),
          ],
        ),
      ],
    );
  }
}
