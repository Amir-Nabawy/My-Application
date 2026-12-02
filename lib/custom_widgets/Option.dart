import 'package:flutter/material.dart';

class Option extends StatelessWidget {
  const Option({super.key, required this.icon, required this.text});
  final Icon icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26.55, vertical: 10),
      child: Row(
        children: [
          icon,
          SizedBox(width: 20),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Color(0xff181725),
                fontSize: 18,
                fontWeight: FontWeight(600),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Spacer(),
          Icon(Icons.arrow_forward_ios),
        ],
      ),
    );
  }
}
