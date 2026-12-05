import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/ProductCard.dart';

class SearchEgg extends StatelessWidget {
  const SearchEgg({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  ProductCard(
                    image: "assets/egg.png",
                    nameText: "Egg Chicken Red",
                    text: "4pcs, Price",
                    price: "\$1.99",
                  ),
                  SizedBox(width: 15),
                  ProductCard(
                    image: "assets/basket_Egg.png",
                    nameText: "Egg Chicken White",
                    text: "4pcs, Price",
                    price: "\$1.50",
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  ProductCard(
                    image: "assets/pasta.png",
                    nameText: "Egg Pasta ",
                    text: "300gm, Price",
                    price: "\$15.99",
                  ),
                  SizedBox(width: 15),
                  ProductCard(
                    image: "assets/noodles.png",
                    nameText: "Egg Noodles",
                    text: "400g, Price",
                    price: "\$15.99",
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  ProductCard(
                    image: "assets/Garden.png",
                    nameText: "Mayonnais Eggless",
                    text: "325ml, Price",
                    price: "\$4.99",
                  ),
                  SizedBox(width: 15),
                  ProductCard(
                    image: "assets/Egg_noodels.png",
                    nameText: "Egg Noodles",
                    text: "400gm, Price",
                    price: "\$4.99",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
