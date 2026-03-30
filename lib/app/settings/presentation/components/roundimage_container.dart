import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RoundImageContainer extends StatelessWidget {
  final String imageUrl;
  final double size;

  RoundImageContainer({required this.imageUrl, this.size = 100.0});

  @override
  Widget build(BuildContext context) {
    double screenWidth = (MediaQuery.of(context).size.width / 2) - 70;

    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
                color: Colors.white,
                width: 2.0), // Optional: border around the image
          ),
          child: ClipOval(
            child: FittedBox(
              fit: BoxFit.contain,
              child: Image.asset(
                //imageUrl,
                'assets/avatar.jpeg',
                width: 90,
                height: 90,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: screenWidth,
          child: IconButton(
            icon: SvgPicture.asset('assets/editIcon.svg'), // Use any desired icon
            onPressed: () {
              // Implement edit functionality here
            },
          ),
        ),
      ],
    );
  }
}
