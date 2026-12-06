// ignore_for_file: file_names

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class Sleder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 125,
        autoPlay: true,
        autoPlayAnimationDuration: Duration(seconds: 3),
        viewportFraction: 1,
      ),

      items: image.map((i) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 5.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(
                  image: Image.asset(i).image,
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}

List<String> image = [
  "assets/Gemini_Generated_Image_j81imej81imej81i.jpg",
  "assets/garden_ngfresh.jpg",
  "assets/desconet_baner.jpg",
];
