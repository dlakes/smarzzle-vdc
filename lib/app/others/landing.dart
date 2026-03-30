import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final List<String> imgList = [
  'assets/slide1.png',
  'assets/slide2.png',
  'assets/slide3.png',
];

final List<Widget> imageSliders = imgList.map((item) {
  return Container(
    margin: EdgeInsets.all(5.0),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(5.0),
      child: Stack(
        children: [
          Image.asset(
            item,
            fit: BoxFit.cover,
            width: 1200,
            height: 700,
          ),
          Positioned(
            bottom: 20,
            left: 20,
            child: Text(
              'No. ${imgList.indexOf(item)} image',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}).toList();

class Landing extends StatefulWidget {
  @override
  _LandingState createState() => _LandingState();
}

class _LandingState extends State<Landing> {
  int _current = 0;
  //final CarouselController? _controller = CarouselController();
  final CarouselSliderController? _controller = CarouselSliderController();

  final List<String> captions = [
    'Conveniently create your virtual dollar card \n with Smarzzle',
    'Conveniently create your virtual dollar card \n with Smarzzle',
    'Conveniently create your virtual dollar card \n with Smarzzle'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 95.h),
          Text(
            "Smarzzle",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 39.sp,
              fontWeight: FontWeight.bold,
              color: Color(0XFF446BD0),
            ),
          ),
          SizedBox(height: 112.h),
          CarouselSlider(
            items: imageSliders,
            carouselController: _controller,
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 1.0,
              aspectRatio: 2.0,
              onPageChanged: (index, reason) {
                setState(() {
                  _current = index;
                });
              },
            ),
          ),
          SizedBox(height: 7.h),
          CarouselSlider(
            items: captions.map((caption) {
              return Center(
                child: Text(
                  caption,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0XFF446BD0),
                    fontFamily: 'Inter',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
            carouselController: _controller,
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 1.0,
              aspectRatio: 10.0,
              onPageChanged: (index, reason) {
                setState(() {
                  _current = index;
                });
              },
            ),
          ),
          SizedBox(height: 7.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: imgList.asMap().entries.map((entry) {
              return GestureDetector(
                onTap: () => _controller?.animateToPage(entry.key),
                child: Container(
                  width: 12.w,
                  height: 12.h,
                  margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 2.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Color(0XFF446BD0))
                        .withOpacity(_current == entry.key ? 0.9 : 0.4),
                  ),
                ),
              );
            }).toList(),
          ),
          Spacer(),
          Padding(
            padding: EdgeInsets.only(bottom: 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildButton("Login", Colors.white, Color(0XFF446BD0),
                    () => Get.toNamed('/login')),
                SizedBox(width: 15.w),
                _buildButton("Register", Color(0XFF446BD0),
                    Colors.white.withOpacity(0.9), () => Get.toNamed('/register_email')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ElevatedButton _buildButton(
      String text, Color backgroundColor, Color textColor, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        minimumSize: Size(167.w, 60.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        textStyle: TextStyle(fontSize: 21.sp, fontFamily: 'DMSans', fontWeight: FontWeight.bold),
      ),
      child: Text(text),
    );
  }
}
