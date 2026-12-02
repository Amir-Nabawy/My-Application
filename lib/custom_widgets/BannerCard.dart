
 
import 'package:flutter/material.dart';


class BannerCard extends StatelessWidget {
  const BannerCard({
    super.key, required this.image, required this.text, required this.color,
  });
   final String image ;
   final String text ;
   final Color color ;


  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 248.19,
          height: 105,
          padding: EdgeInsets.symmetric(horizontal: 16.94),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: color,
          ),
          child: Row(
            children: [
              Image.asset(
                 image,
              ),
              SizedBox(width: 15),
              Text(
                 text,
                style: TextStyle(
                  fontWeight: FontWeight(600),
                  fontSize: 20,
                  color: Color(0xff3E423F),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}