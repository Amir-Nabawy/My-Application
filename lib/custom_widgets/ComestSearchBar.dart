

import 'package:flutter/material.dart';

class ComestSearchBar extends StatelessWidget {
  const ComestSearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.blueGrey,
      decoration: InputDecoration(
        fillColor: Color(0xffF2F3F2),
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(15),
        ),
        prefixIcon: Icon(Icons.search, color: Color(0xff181B19)),
        hintText: "Search Store",
        hintStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight(600),
          color: Color(0xff7C7C7C),
        ),
      ),
    );
  }
}
