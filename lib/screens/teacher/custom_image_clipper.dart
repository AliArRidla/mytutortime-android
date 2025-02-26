import 'package:flutter/material.dart';

class CustomImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width * 0.1, size.height * 0.2);

    //first line
    path.cubicTo(size.width * 0.1, size.height * 0.2, size.width * 0.5,
        size.height * 0.1, size.width * 0.8, size.height * 0.2);

    //second line
    path.cubicTo(size.width * 0.8, size.height * 0.2, size.width * 0.9,
        size.height * 0.5, size.width * 0.8, size.height * 0.8);

    //third line
    path.cubicTo(size.width * 0.8, size.height * 0.8, size.width * 0.5,
        size.height * 0.9, size.width * 0.1, size.height * 0.8);

    path.cubicTo(size.width * 0.1, size.height * 0.8, size.width * 0.01,
        size.height * 0.5, size.width * 0.1, size.height * 0.20);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomImageClipper oldClipper) => false;
}