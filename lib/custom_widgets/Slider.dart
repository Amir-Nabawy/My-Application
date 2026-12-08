// ignore_for_file: file_names

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Sleder extends StatefulWidget {
  const Sleder({super.key});

  @override
  State<Sleder> createState() => _SlederState();
}

int active = 0;

class _SlederState extends State<Sleder> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 125,
            autoPlay: true,
            autoPlayAnimationDuration: const Duration(seconds: 3),
            viewportFraction: 1,
            onPageChanged: (index, reason) {
              setState(() {
                active = index;
              });
            },
          ),
          items: image.map((i) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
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
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AnimatedSmoothIndicator(
            activeIndex: active,
            count: image.length,
            effect: ExpandingDotsEffect(
              activeDotColor: Color(0xff53B175),
              dotHeight: 7,
              dotWidth: 7,
            ),
          ),
        ),
      ],
    );
  }
}

List<String> image = [
  "assets/Gemini_Generated_Image_j81imej81imej81i.jpg",
  "assets/garden_ngfresh.jpg",
  "assets/desconet_baner.jpg",
];
