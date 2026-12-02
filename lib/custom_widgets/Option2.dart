
import 'package:flutter/material.dart';

class Option2 extends StatelessWidget {
  const Option2({
    super.key,
    required this.image,
    required this.text1,
    required this.text,
    required this.price,
  });
  final String image;
  final String text1;
  final String text;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 32),

      child: Row(
        children: [
          Image.asset(image, height: 70),
          SizedBox(width: 42),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text1,
                  style: TextStyle(
                    color: Color(0xff181725),
                    fontSize: 18,
                    fontWeight: FontWeight(600),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 5.83),
                Text(
                  text,
                  style: TextStyle(fontSize: 14, color: Color(0xff7C7C7C)),
                ),
              ],
            ),
          ),

          Text(
            price,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight(600)),
          ),
          SizedBox(width: 16),
          // Spacer(),
          Icon(Icons.arrow_forward_ios),
        ],
      ),
    );
  }
}
