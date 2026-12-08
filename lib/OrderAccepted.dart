// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_application_3/bottom_nav_bar.dart';
import 'package:flutter_application_3/custom_widgets/AppBotton.dart';

class OrderAccepted extends StatelessWidget {
  const OrderAccepted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 150),
              Center(child: Image.asset("assets/Check.png")),
              SizedBox(height: 80),
              Text(
                "Your Order has been\naccepted",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight(600)),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                " Your items has been placcd and is on\nit’s way to being processed",
                style: TextStyle(
                  fontWeight: FontWeight(600),
                  color: Color(0xff7C7C7C),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 60),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: AppBotton(
                  text: "Track Order",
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
                  textcollor: Color(0xff181725),
                  fontWeight: FontWeight(600),
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
