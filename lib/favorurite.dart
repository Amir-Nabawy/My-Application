import 'package:flutter/material.dart';
import 'package:flutter_application_3/bottom_nav_bar.dart';
import 'package:flutter_application_3/custom_widgets/AppBotton.dart';
import 'package:flutter_application_3/custom_widgets/Option2.dart';
import 'package:flutter_application_3/custom_widgets/screen_widgets/Order_Error.dart';

class Favorurite extends StatelessWidget {
  const Favorurite({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          SizedBox(height: 6.99),

          Center(
            child: Text(
              "Favorurite",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(height: 32),
          Divider(),
          SingleChildScrollView(
            child: SizedBox(
              height: 550,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Option2(
                      image: "assets/sprite.png",
                      text1: "Sprite Can",
                      text: "325ml, Price",
                      price: "\$1.50",
                    ),
                    Divider(indent: 25.2, endIndent: 25.2),
                    Option2(
                      image: "assets/coke.png",
                      text1: "Diet Coke",
                      text: "355ml, Price",
                      price: "\$1.99",
                    ),
                    Divider(indent: 25.2, endIndent: 25.2),
                    Option2(
                      image: "assets/tree_top.png",
                      text1: "Apple & Grape Juice",
                      text: "2L, Price",
                      price: "\$15.50",
                    ),
                    Divider(indent: 25.2, endIndent: 25.2),
                    Option2(
                      image: "assets/cocacola.png",
                      text1: "Coca Cola Can",
                      text: "325ml, Price",
                      price: "\$4.99",
                    ),
                    Divider(indent: 25.2, endIndent: 25.2),
                    Option2(
                      image: "assets/peps.png",
                      text1: "Pepsi Can ",
                      text: "330ml, Price",
                      price: "\$4.99",
                    ),
                  ],
                ),
              ),
            ),
          ),

          Divider(),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => OrderError(),
                );
              },
              child: AppBotton(
                text: "Add All To Cart",
                color: Color(0xff53B175),
                textcollor: Color(0xffFCFCFC),
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          SizedBox(height: 24),
        ],
      ),
    );
  }
}
