// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_3/bottom_nav_bar.dart';
import 'package:flutter_application_3/custom_widgets/AppBotton.dart';

class OrderError extends StatelessWidget {
  const OrderError({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 40, vertical: 50),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            color: Colors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 26),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.close,
                    size: 30,
                    color: Colors.black,
                    fontWeight: FontWeight(600),
                  ),
                ),
                SizedBox(height: 25),
                Image.asset("assets/Bag.png"),
                SizedBox(height: 49),
                Center(
                  child: Text(
                    "Oops! Order Failed",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight(600)),
                  ),
                ),
                SizedBox(height: 25),
                Center(
                  child: Text(
                    "Something went tembly wrong.",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight(500),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                ),
                SizedBox(height: 50),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: AppBotton(
                    text: "Please Try Again",
                    color: Color(0xff53B175),
                    textcollor: Color(0xffFFF9FF),
                    fontWeight: FontWeight(600),
                    fontSize: 18,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return BottomNavBar();
                        },
                      ),
                      (e) => false,
                    );
                  },

                  child: AppBotton(
                    text: "Back to home",
                    color: Color(0xffFFF9FF),
                    textcollor: Colors.black,
                    fontWeight: FontWeight(600),
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
