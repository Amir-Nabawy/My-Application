import 'package:flutter/material.dart';

class Boxtitle extends StatelessWidget {
  const Boxtitle({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            // color: Color(0xffB1B1B1),
            border: Border.all(color: Color(0xffB1B1B1)),
          ),
        ),
        SizedBox(width: 12),
        Text(text, style: TextStyle(fontSize: 18, color: Color(0xff181725))),
      ],
    );
  }
}
