


import 'package:flutter/material.dart';

class OptionRow2 extends StatelessWidget {
  const OptionRow2({super.key, required this.text, required this.image, required this.color});
  final String text;
  final String image;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight(600),
                color: color,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Image.asset(image),
          SizedBox(width: 15),
          Icon(Icons.arrow_forward_ios),
        ],
      ),
    );
  }
}
