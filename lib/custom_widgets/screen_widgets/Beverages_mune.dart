import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/ProductCard.dart';

class BeveragesMune extends StatelessWidget {
  const BeveragesMune({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    ProductCard(
                      image: "assets/coke.png",
                      nameText: "Diet Coke",
                      text: "355ml, Price",
                      price: "\$1.99",
                    ),
                    SizedBox(width: 14.8),
                    ProductCard(
                      image: "assets/sprite.png",
                      nameText: "Sprite Can",
                      text: "325ml, Price",
                      price: "\$1.50",
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    ProductCard(
                      image: "assets/tree_top.png",
                      nameText: "Apple & Grape \nJuice",
                      text: "2L, Price",
                      price: "\$15.99",
                    ),
                    SizedBox(width: 14.8),
                    ProductCard(
                      image: "assets/tree_top_.png",
                      nameText: "Orenge Juice",
                      text: "2L, Price",
                      price: "\$15.99",
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    ProductCard(
                      image: "assets/cocacola.png",
                      nameText: "Coca Cola Can",
                      text: "325ml, Price",
                      price: "\$4.99",
                    ),
                    SizedBox(width: 14.8),
                    ProductCard(
                      image: "assets/peps.png",
                      nameText: "Pepsi Can ",
                      text: "330ml, Price",
                      price: "\$4.99",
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
