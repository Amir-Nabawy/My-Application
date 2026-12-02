

import 'package:flutter/material.dart';

class Snakmenu extends StatelessWidget {
  const Snakmenu({
    super.key,
    required this.color,
    required this.image,
    required this.text,
    required this.onColor,
  });
  final Color color;
  final Color onColor;
  final String image;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      height: 189,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(18),
        color: onColor,
      ),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 17.4),
            Center(child: Image.asset(image, width: 110, height: 62)),
            SizedBox(height: 20),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: Color(0xff181725),
                  fontSize: 16,
                  fontWeight: FontWeight(600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
