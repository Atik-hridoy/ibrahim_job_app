import 'package:flutter/material.dart';

class BackgroundCircles extends StatelessWidget {
  const BackgroundCircles({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: -125,
          top: -149,
          child: Container(
            width: 256,
            height: 256,
            decoration: ShapeDecoration(
              color: Colors.white.withOpacity(0.05000000074505806),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(33554400),
              ),
            ),
          ),
        ),
        Positioned(
          left: 239,
          top: 796,
          child: Container(
            width: 384,
            height: 384,
            decoration: ShapeDecoration(
              color: Colors.white.withOpacity(0.05000000074505806),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(33554400),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
