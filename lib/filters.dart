import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/Check_bottom.dart';
import 'package:flutter_application_3/custom_widgets/AppBotton.dart';
import 'package:flutter_application_3/custom_widgets/Boxtitle.dart';

class Filters extends StatelessWidget {
  const Filters({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10.0,
                vertical: 8,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.close,
                      size: 27,
                      fontWeight: FontWeight(600),
                      color: Color(0xff181725),
                    ),
                  ),
                  SizedBox(width: 112),
                  Text(
                    "Filters",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight(600),
                      color: Color(0xff181725),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 31),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 225, 228, 225),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 30,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Categories",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight(600),
                        ),
                      ),
                      SizedBox(height: 25),
                      Checkbottom(text: "Eggs"),
                      SizedBox(height: 20),
                      Boxtitle(text: "Noodles & Pasta"),
                      SizedBox(height: 20),
                      Boxtitle(text: "Chips & Crisps"),
                      SizedBox(height: 20),
                      Boxtitle(text: "Fast Food"),
                      SizedBox(height: 40),
                      Text(
                        "Brand",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight(600),
                        ),
                      ),
                      SizedBox(height: 25),
                      Boxtitle(text: "Individual Callection"),
                      SizedBox(height: 20),
                      Checkbottom(text: "Cocola"),
                      SizedBox(height: 20),
                      Boxtitle(text: "Ifad"),
                      SizedBox(height: 20),
                      Boxtitle(text: "Kazi Farmas"),
                      SizedBox(height: 20),
                      AppBotton(
                        text: "Apply Filter",
                        color: Color(0xff53B175),
                        textcollor: Color(0xffFFF9FF),
                        fontWeight: FontWeight(600),
                        fontSize: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
