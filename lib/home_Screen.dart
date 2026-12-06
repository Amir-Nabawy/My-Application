// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_application_3/Product_Detail.dart';
import 'package:flutter_application_3/custom_widgets/BannerCard.dart';
import 'package:flutter_application_3/custom_widgets/ComestSearchBar.dart';
import 'package:flutter_application_3/custom_widgets/ProductCard.dart';
import 'package:flutter_application_3/custom_widgets/Slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.71),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset("assets/Group.png", height: 30.8),

                SizedBox(height: 9.17),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on, color: Color(0xff4C4F4D)),

                    Text(
                      "Dhaka, Banassre",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff4C4F4D),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                ComestSearchBar(),
                SizedBox(height: 20),
                Sleder(),
                SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Exclusive Offer",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff181725),
                      ),
                    ),
                    Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff53B175),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                SizedBox(
                  height: 275,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) => SizedBox(width: 15.7),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      String image = "";
                      String name = "";
                      String text = "";
                      String price = "";

                      if (index == 0) {
                        image = "assets/banana.png";
                        name = "Organic Bananas";
                        text = "7pcs, Priceg";
                        price = "\$4.99";
                      } else if (index == 1) {
                        image = "assets/pngfuel_1.png";
                        name = "Red Apple";
                        text = "1kg, Priceg";
                        price = "\$4.99";
                      } else if (index == 2) {
                        image = "assets/mango.webp";
                        name = "Mango";
                        text = "1kg, Priceg";
                        price = "\$4.99";
                      }

                      return InkWell(
                        onTap: () {
                          if (index == 1) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ProductDetail(),
                              ),
                            );
                          }
                        },
                        child: ProductCard(
                          image: image,
                          nameText: name,
                          text: text,
                          price: price,
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Best Selling",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight(600),
                        color: Color(0xff181725),
                      ),
                    ),
                    Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(600),
                        color: Color(0xff53B175),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                SizedBox(
                  height: 275,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) => SizedBox(width: 12),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      String image = "";
                      String name = "";
                      String text = "";
                      String price = "";

                      if (index == 0) {
                        image = "assets/Bell.png";
                        name = "Bell Pepper Red";
                        text = "1kg, Priceg";
                        price = "\$4.99";
                      } else if (index == 1) {
                        image = "assets/pngfuel_3.png";
                        name = "Ginger";
                        text = "250gm, Priceg";
                        price = "\$2.99";
                      } else if (index == 2) {
                        image = "assets/tomato.jpg";
                        name = "Tomato";
                        text = "1kg, Priceg";
                        price = "\$3.99";
                      }
                      return ProductCard(
                        image: image,
                        nameText: name,
                        text: text,
                        price: price,
                      );
                    },
                  ),
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Groceries",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight(600),
                        color: Color(0xff181725),
                      ),
                    ),
                    Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(600),
                        color: Color(0xff53B175),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                SizedBox(
                  height: 110,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) =>
                        SizedBox(width: 14.95),
                    itemCount: 2,
                    itemBuilder: (context, index) => BannerCard(
                      image: index == 0
                          ? "assets/pulses.png"
                          : "assets/rice_1.png",

                      text: index == 0 ? "Pulses" : "Rice",
                      color: index == 0 ? Color(0xffF8A44C) : Color(0xff53B175),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 280,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) => SizedBox(width: 15),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      String image = "";
                      String name = "";
                      String text = "";
                      String price = "";

                      if (index == 0) {
                        image = "assets/pngfuel_4.png";
                        name = "Beef Bone";
                        text = "1kg, Priceg";
                        price = "\$5.99";
                      } else if (index == 1) {
                        image = "assets/pngfuel_5.png";
                        name = "Broiler Chicken";
                        text = "1kg, Priceg";
                        price = "\$4.99";
                      } else if (index == 2) {
                        image = "assets/strips.jpg";
                        name = "Chicken Strips";
                        text = "700g, Priceg";
                        price = "\$3.99";
                      }
                      return ProductCard(
                        image: image,
                        nameText: name,
                        text: text,
                        price: price,
                      );
                    },
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

