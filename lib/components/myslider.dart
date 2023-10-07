import 'package:brainworld/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:brainworld/components/utilities_widgets/my_margins.dart';

class MySlider extends StatefulWidget {
  const MySlider({super.key});

  @override
  State<MySlider> createState() => _MySliderState();
}

class _MySliderState extends State<MySlider> {
  int activeIndex = 0;
  final CarouselController _carouselController = CarouselController();
  List images = [
    "https://brainworldinc.com/mobileimages/labslide1.jpg",
    "https://brainworldinc.com/mobileimages/labslide2.jpg",
    "https://brainworldinc.com/mobileimages/labslide3.jpg"
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      // width: size(context).width * 0.9,
      margin: EdgeInsets.all(5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 210,
            child: CarouselSlider.builder(
              itemCount: images.length,
              carouselController: _carouselController,
              options: CarouselOptions(
                enlargeCenterPage: true,
                enlargeFactor: 0.22,
                viewportFraction: 0.9,
                // autoPlay: true,
                autoPlayAnimationDuration: Duration(seconds: 1),
                autoPlayInterval: Duration(seconds: 60),
                onPageChanged: (index, reason) {
                  setState(() {
                    activeIndex = index;
                  });
                },
                height: 600,
              ),
              itemBuilder: (ctx, index, realIndex) {
                return buildImage(images[index], index);
              },
            ),
          ),
          MyMargins.topMargin(15),
          buildIndicator()
        ],
      ),
    );
  }

  Widget buildImage(url, int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 0),
      height: 500,
      child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: CachedNetworkImage(
            imageUrl: url,
            width: 900,
            fit: BoxFit.cover,
          )
          // Image.asset(
          //   url,
          //   width: 900,
          //   fit: BoxFit.cover,
          // ),
          ),
    );
  }

  Widget buildIndicator() => AnimatedSmoothIndicator(
        effect: ExpandingDotsEffect(
            dotWidth: 12,
            dotHeight: 7,
            activeDotColor: Color.fromARGB(255, 255, 164, 115)),
        activeIndex: activeIndex,
        count: images.length,
        onDotClicked: (index) {
          setState(() {
            activeIndex = index;
          });
          _carouselController.jumpToPage(index);
        },
      );
}
