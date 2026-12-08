// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_3/OrderAccepted.dart';
import 'package:flutter_application_3/custom_widgets/AppBotton.dart';
import 'package:flutter_application_3/custom_widgets/OptionRow.dart';
import 'package:flutter_application_3/custom_widgets/option_row2.dart';

class Sheet extends StatelessWidget {
  const Sheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
          child: Row(
            children: [
              Text(
                "Checkout",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight(600)),
              ),
              Spacer(),

              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },

                child: Icon(Icons.close, size: 30, fontWeight: FontWeight(600)),
              ),
            ],
          ),
        ),

        Divider(),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  OptionRow(text: "Delivery", endText: "Select Method"),

                  Divider(),

                  OptionRow2(
                    text: "Pament",
                    image: "assets/card.png",
                    color: Color(0xff7C7C7C),
                  ),
                  Divider(),

                  OptionRow(text: "Promo Code", endText: "Pick discount"),
                  Divider(),
                  OptionRow(text: "Total Cost", endText: "\$13.97"),
                  Divider(),
                  SizedBox(height: 10),
                  Text(
                    "By placing an order you agree to our",
                    style: TextStyle(
                      fontWeight: FontWeight(600),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "Terms ",
                        style: TextStyle(
                          fontWeight: FontWeight(600),
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        "And",
                        style: TextStyle(
                          fontWeight: FontWeight(600),
                          color: Color(0xff7C7C7C),
                        ),
                      ),
                      Text(
                        " Conditions",
                        style: TextStyle(fontWeight: FontWeight(600)),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderAccepted(),
                        ),
                      );
                    },
                    child: AppBotton(
                      text: "Place Order",
                      color: Color(0xff53B175),
                      textcollor: Color(0xffFFF9FF),
                      fontWeight: FontWeight(600),
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
