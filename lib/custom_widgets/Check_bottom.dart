import 'package:flutter/material.dart';

class Checkbottom extends StatelessWidget {
  const Checkbottom({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Color(0xff53B175),
          ),
          child: Icon(
            Icons.check,
            color: Color(0xffFFFFFF),
            size: 17,
            fontWeight: FontWeight(800),
          ),
        ),
        SizedBox(width: 12),
        Text( text, style: TextStyle(fontSize: 18, color: Color(0xff53B175))),
      ],
    );
  }
}
