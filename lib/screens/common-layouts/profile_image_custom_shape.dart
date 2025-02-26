import 'package:flutter/material.dart';

class CustomShape extends CustomClipper<Path> {
  @override
  getClip(Size size) {
    double height = size.height;
    double width = size.width;
    var path = Path();
    path.lineTo(0, height - 50);
    path.quadraticBezierTo(width / 2, height, width, height - 50);
    path.lineTo(width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) {
    return true;
  }
}

class MyRectangle extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();
    // paint.color = Colors.red;
    paint.color = Colors.transparent;
    path.lineTo(size.width * 0.4, size.height);
    path.cubicTo(size.width * 0.29, size.height, size.width * 0.16,
        size.height * 0.98, size.width * 0.09, size.height * 0.97);
    path.cubicTo(size.width * 0.06, size.height * 0.97, size.width * 0.06,
        size.height * 0.96, size.width * 0.05, size.height * 0.96);
    path.cubicTo(size.width * 0.04, size.height * 0.95, size.width * 0.04,
        size.height * 0.94, size.width * 0.03, size.height * 0.91);
    path.cubicTo(size.width * 0.01, size.height * 0.77, 0, size.height * 0.61,
        0, size.height * 0.44);
    path.cubicTo(size.width * 0.01, size.height * 0.32, size.width * 0.02,
        size.height / 5, size.width * 0.03, size.height * 0.11);
    path.cubicTo(size.width * 0.04, size.height * 0.07, size.width * 0.04,
        size.height * 0.06, size.width * 0.05, size.height * 0.05);
    path.cubicTo(size.width * 0.06, size.height * 0.04, size.width * 0.07,
        size.height * 0.04, size.width * 0.11, size.height * 0.03);
    path.cubicTo(size.width * 0.34, -0.01, size.width * 0.66, -0.01,
        size.width * 0.89, size.height * 0.03);
    path.cubicTo(size.width * 0.94, size.height * 0.04, size.width * 0.95,
        size.height * 0.04, size.width * 0.96, size.height * 0.05);
    path.cubicTo(size.width * 0.96, size.height * 0.06, size.width * 0.97,
        size.height * 0.07, size.width * 0.97, size.height * 0.1);
    path.cubicTo(size.width, size.height * 0.32, size.width, size.height * 0.63,
        size.width * 0.98, size.height * 0.86);
    path.cubicTo(size.width * 0.97, size.height * 0.94, size.width * 0.96,
        size.height * 0.95, size.width * 0.95, size.height * 0.96);
    path.cubicTo(size.width * 0.92, size.height * 0.97, size.width * 0.77,
        size.height, size.width * 0.65, size.height);
    path.cubicTo(size.width * 0.59, size.height, size.width * 0.46, size.height,
        size.width * 0.4, size.height);
    path.cubicTo(size.width * 0.4, size.height, size.width * 0.4, size.height,
        size.width * 0.4, size.height);

    // path.moveTo(size.width * 0.01,size.height * 0.20);

    //  path.cubicTo(size.width * 0.01,size.height * 0.20,size.width * 0.5, size.height * 0.10 , size.width, size.height * 0.20);

    //  path.cubicTo(size.width,size.height * 0.20,size.width * 1.1, size.height * 0.5 , size.width, size.height);

    //  path.cubicTo(size.width,size.height,size.width * 0.5, size.height * 1.1 , size.width * 0.01, size.height);

    //  path.cubicTo(size.width * 0.01, size.height, 0.0, size.height * 0.5, size.width * 0.01, size.height * 0.20);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class CustomProfileShape extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    Path path = Path();
    paint.color = Colors.transparent;

    path.moveTo(size.width * 0.10, size.height * 0.20);

    path.cubicTo(size.width * 0.10, size.height * 0.20, size.width * 0.5,
        size.height * 0.10, size.width, size.height * 0.20);

    path.cubicTo(size.width, size.height * 0.20, size.width * 1.1,
        size.height * 0.5, size.width, size.height);

    path.cubicTo(size.width, size.height, size.width * 0.5, size.height * 1.1,
        size.width * 0.10, size.height);

    path.cubicTo(size.width * 0.10, size.height, 0.0, size.height * 0.5,
        size.width * 0.10, size.height * 0.20);

    canvas.drawPath(path, paint);
    // canvas.clipPath(path);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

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
