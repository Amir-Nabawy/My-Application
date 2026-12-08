import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_widgets/AppBotton.dart';
import 'package:flutter_application_3/login_screen.dart';

class WelcomScreen extends StatelessWidget {
  const WelcomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: Image.asset("assets/8140.png").image,
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image.asset("assets/white.png"),
              SizedBox(height: 30),
              Text(
                "Welcome \n to our store",
                style: TextStyle(
                  color: Color(0xffFFFFFF),
                  fontSize: 48,
                  fontWeight: .w400,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                "Ger your groceries in as fast as one hour",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              SizedBox(height: 40),
              InkWell(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                  );
                },
                child: AppBotton(
                  text: "Get Started",
                  color: Color(0xff53B175),
                  textcollor: Colors.white,
                  fontWeight: FontWeight(600),
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 75),
            ],
          ),
        ),
      ),
    );
  }
}
