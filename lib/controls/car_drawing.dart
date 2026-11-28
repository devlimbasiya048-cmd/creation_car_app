import 'package:flutter/material.dart';

class CarDrawing extends StatelessWidget {
  final double width;
  final double height;

  const CarDrawing({
    super.key,
    this.width = 200,
    this.height = 100,
    
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: CarPainter(),
      ),
    );
  }
}

class CarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF171717)
      ..style = PaintingStyle.fill;

    final rect = Rect.fromLTWH(10, size.height * 0.3, size.width - 20, size.height * 0.4);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(24));
    canvas.drawRRect(rrect, paint);

    final windowPaint = Paint()..color = const Color(0xFFB0B7C3);
    final windowRect = Rect.fromLTWH(30, size.height * 0.18, size.width - 60, size.height * 0.25);
    canvas.drawRRect(RRect.fromRectAndRadius(windowRect, const Radius.circular(16)), windowPaint);

    final wheelPaint = Paint()..color = Colors.black;
    canvas.drawCircle(Offset(size.width * 0.28, size.height * 0.72), 20, wheelPaint);
    canvas.drawCircle(Offset(size.width * 0.75, size.height * 0.72), 20, wheelPaint);
    canvas.drawCircle(Offset(size.width * 0.28, size.height * 0.72), 8, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(size.width * 0.75, size.height * 0.72), 8, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
