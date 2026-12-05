

import 'package:flutter/material.dart';

class OptionRow extends StatelessWidget {
  const OptionRow({super.key, required this.text, required this.endText});
  final String text;
  final String endText;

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
                color: Color(0xff7C7C7C),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            endText,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight(600)),
          ),
          SizedBox(width: 15),
          Icon(Icons.arrow_forward_ios),
        ],
      ),
    );
  }
}
