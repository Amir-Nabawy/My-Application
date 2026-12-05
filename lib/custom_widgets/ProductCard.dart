// ignore: file_names
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.image,
    required this.nameText,
    required this.text,
    required this.price,
  });
  final String image;
  final String nameText;
  final String text;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 173.32,
      height: 275,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffE2E2E2)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 19.4),
          Center(child: Image.asset(image, width: 110, height: 62)),
          // SizedBox(height: 30),
          Spacer(),
          Text(
            nameText,
            style: TextStyle(
              color: Color(0xff181725),
              fontSize: 16,
              fontWeight: FontWeight(600),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          Text(text, style: TextStyle(color: Color(0xff7C7C7C), fontSize: 14)),
          SizedBox(height: 36),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight(600),
                  color: Color(0xff181725),
                ),
              ),
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  color: Color(0xff53B175),
                ),
                child: Icon(Icons.add, color: Color(0xffFFFFFF), size: 17),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
