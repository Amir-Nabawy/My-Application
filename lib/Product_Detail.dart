// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/AppBotton.dart';
import 'package:flutter_application_3/custom_widgets/option_row2.dart';

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 400,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color.fromARGB(255, 226, 230, 226),
            ),
            child: Column(
              children: [
                SizedBox(height: 70),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),

                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.arrow_back_ios, size: 25),
                      ),
                      Spacer(),
                      Icon(Icons.file_upload_outlined, size: 30),
                    ],
                  ),
                ),
                SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Center(child: Image.asset("assets/BigApple.png")),
                ),
                SizedBox(height: 30),
                Image.asset("assets/123.png"),
                SizedBox(height: 30),
              ],
            ),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Naturel Red Apple",
                        style: TextStyle(fontSize: 24, fontWeight: .w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.favorite_outline),
                  ],
                ),
                Text(
                  "1kg, Price",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff7C7C7C),
                    fontWeight: .w600,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Icon(
                      Icons.remove,
                      color: Color(0xffB3B3B3),
                      fontWeight: .w600,
                    ),
                    SizedBox(width: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: Color(0xffE2E2E2)),
                      ),
                      child: Text(
                        "1",
                        style: TextStyle(fontSize: 16, fontWeight: .w600),
                      ),
                    ),
                    SizedBox(width: 20),
                    Icon(
                      Icons.add,
                      color: Color(0xff53B175),
                      fontWeight: .w600,
                    ),
                    Spacer(),
                    Text(
                      "\$4.99",
                      style: TextStyle(fontSize: 24, fontWeight: .w800),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Divider(),
                SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      "Product Detail",
                      style: TextStyle(fontSize: 18, fontWeight: .w600),
                    ),
                    Spacer(),
                    Icon(Icons.keyboard_arrow_down, size: 35),
                  ],
                ),
                Text(
                  "Apples are nutritious. Apples may be good for weight loss. apples may be good for your heart. As part of a healtful and varied diet.",
                  style: TextStyle(fontSize: 14, color: Color(0xff7C7C7C)),
                ),
                SizedBox(height: 10),
                Divider(),
                SizedBox(height: 5),

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Nutritions",
                        style: TextStyle(fontSize: 18, fontWeight: .w600),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: Color.fromARGB(255, 223, 221, 221),
                      ),
                      child: Text(
                        "100gr",
                        style: TextStyle(
                          fontSize: 9,
                          color: Color(0xff7C7C7C),
                          fontWeight: .w600,
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Icon(Icons.arrow_forward_ios),
                  ],
                ),
                SizedBox(height: 5),
                Divider(),
                OptionRow2(
                  text: "Review",
                  image: "assets/star.png",
                  color: Colors.black,
                ),
                SizedBox(height: 10),
                AppBotton(
                  text: "Add To Basket",
                  color: Color(0xff53B175),
                  textcollor: Colors.white,
                  fontWeight: .w600,
                  fontSize: 16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
