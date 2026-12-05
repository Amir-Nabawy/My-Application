import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/AppBotton.dart';
import 'package:flutter_application_3/custom_widgets/OptionRow.dart';
import 'package:flutter_application_3/OrderAccepted.dart';
import 'package:flutter_application_3/custom_widgets/screen_widgets/Sheet.dart';
import 'package:flutter_application_3/custom_widgets/car_card.dart';
import 'package:flutter_application_3/custom_widgets/data_myCar.dart';

class MyCart extends StatelessWidget {
  const MyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          SizedBox(height: 6.99),
          Center(
            child: Text(
              "My Cart",
              style: TextStyle(fontWeight: FontWeight(600), fontSize: 20),
            ),
          ),
          SizedBox(height: 32),
          Divider(),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) =>
                  Cartitem(dataCar: dateCar[index]),
              itemCount: dateCar.length,
              separatorBuilder: (context, index) =>
                  Divider(indent: 25, endIndent: 25, height: 30),
            ),
          ),
          // Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) => Sheet(),
                );
              },
              child: AppBotton(
                text: "Go to Checkout",
                color: Color(0xff53B175),
                textcollor: Color(0xffFCFCFC),
                fontWeight: FontWeight(600),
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
