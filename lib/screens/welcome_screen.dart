import 'dart:math';
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';

// ================= CAR ICON =================

class CarCareIcon extends StatelessWidget {
  const CarCareIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final iconWidth = (screenWidth * 0.82).clamp(240.0, 320.0);

    return Center(
      child: SizedBox(
        width: iconWidth,
        height: iconWidth * 0.48,
        child: CustomPaint(
          painter: CarPainter(),
        ),
      ),
    );
  }
}

class CarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 360;
    final sy = size.height / 170;

    Paint shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.12)
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        7,
      );

    Path shadow = Path();
    shadow.moveTo(55 * sx, 116 * sy);
    shadow.quadraticBezierTo(180 * sx, 128 * sy, 305 * sx, 116 * sy);
    shadow.quadraticBezierTo(180 * sx, 132 * sy, 55 * sx, 116 * sy);
    canvas.drawPath(shadow, shadowPaint);

    Paint bodyPaint = Paint()
      ..color = const Color(0xFF171717);

    Path body = Path();

    body.moveTo(48 * sx, 82 * sy);
    body.quadraticBezierTo(45 * sx, 84 * sy, 45 * sx, 91 * sy);
    body.quadraticBezierTo(45 * sx, 101 * sy, 58 * sx, 104 * sy);

    body.lineTo(302 * sx, 104 * sy);

    body.quadraticBezierTo(315 * sx, 101 * sy, 315 * sx, 91 * sy);
    body.quadraticBezierTo(315 * sx, 84 * sy, 308 * sx, 82 * sy);

    body.lineTo(265 * sx, 63 * sy);
    body.quadraticBezierTo(250 * sx, 55 * sy, 232 * sx, 52 * sy);

    body.lineTo(128 * sx, 52 * sy);
    body.quadraticBezierTo(108 * sx, 55 * sy, 93 * sx, 63 * sy);

    body.close();
    canvas.drawPath(body, bodyPaint);

    Paint hoodPaint = Paint()
      ..color = const Color(0xFF202020);

    Path hood = Path();
    hood.moveTo(45 * sx, 83 * sy);
    hood.quadraticBezierTo(62 * sx, 77 * sy, 88 * sx, 76 * sy);
    hood.lineTo(103 * sx, 65 * sy);
    hood.lineTo(91 * sx, 82 * sy);
    hood.close();
    canvas.drawPath(hood, hoodPaint);

    Paint windowPaint = Paint()
      ..color = const Color(0xFF292929);

    Path leftWindow = Path();
    leftWindow.moveTo(108 * sx, 63 * sy);
    leftWindow.quadraticBezierTo(120 * sx, 55 * sy, 133 * sx, 53 * sy);
    leftWindow.lineTo(174 * sx, 53 * sy);
    leftWindow.lineTo(168 * sx, 73 * sy);
    leftWindow.lineTo(103 * sx, 73 * sy);
    leftWindow.close();
    canvas.drawPath(leftWindow, windowPaint);

    Path rightWindow = Path();
    rightWindow.moveTo(180 * sx, 53 * sy);
    rightWindow.lineTo(226 * sx, 54 * sy);
    rightWindow.quadraticBezierTo(241 * sx, 57 * sy, 253 * sx, 65 * sy);
    rightWindow.lineTo(268 * sx, 73 * sy);
    rightWindow.lineTo(181 * sx, 73 * sy);
    rightWindow.close();
    canvas.drawPath(rightWindow, windowPaint);

    Paint dividerPaint = Paint()
      ..color = const Color(0xFF111111)
      ..strokeWidth = 3 * sx;

    canvas.drawLine(
      Offset(176 * sx, 53 * sy),
      Offset(176 * sx, 73 * sy),
      dividerPaint,
    );

    Paint highlightPaint = Paint()
      ..color = const Color(0xFF3A3A3A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2 * sx;

    Path highlight = Path();
    highlight.moveTo(119 * sx, 79 * sy);
    highlight.quadraticBezierTo(180 * sx, 73 * sy, 245 * sx, 79 * sy);
    canvas.drawPath(highlight, highlightPaint);

    drawWheel(canvas, Offset(98 * sx, 105 * sy), 22 * sx);
    drawWheel(canvas, Offset(262 * sx, 105 * sy), 22 * sx);

    Paint lightPaint = Paint()
      ..color = const Color(0xFFFF9A20);

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(48 * sx, 87 * sy),
        width: 7 * sx,
        height: 4 * sy,
      ),
      lightPaint,
    );

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(310 * sx, 87 * sy),
        width: 6 * sx,
        height: 4 * sy,
      ),
      lightPaint,
    );
  }

  void drawWheel(
    Canvas canvas,
    Offset center,
    double radius,
  ) {
    Paint orange = Paint()
      ..color = const Color(0xFFFF9800)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5;

    canvas.drawCircle(center, radius, orange);

    Paint black = Paint()
      ..color = const Color(0xFF101010);

    canvas.drawCircle(
      center,
      radius - 4,
      black,
    );

    Paint white = Paint()
      ..color = const Color(0xFFF4F4F4);

    canvas.drawCircle(
      center,
      radius * 0.52,
      white,
    );

    Paint centerPaint = Paint()
      ..color = const Color(0xFF252525);

    canvas.drawCircle(
      center,
      radius * 0.25,
      centerPaint,
    );

    Paint hub = Paint()
      ..color = Colors.white;

    canvas.drawCircle(
      center,
      radius * 0.12,
      hub,
    );

    Paint spoke = Paint()
      ..color = const Color(0xFF555555)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    for (int i = 0; i < 8; i++) {
      double angle = i * pi / 4;
      Offset start = Offset(
        center.dx + radius * 0.20 * cos(angle),
        center.dy + radius * 0.20 * sin(angle),
      );
      Offset end = Offset(
        center.dx + radius * 0.48 * cos(angle),
        center.dy + radius * 0.48 * sin(angle),
      );
      canvas.drawLine(start, end, spoke);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ================= WELCOME SCREEN =================

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF9FBFD),
              Color(0xFFEAF0F7),
            ],
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 28,
              ),

              child: Column(
                children: [

                  const SizedBox(height: 35),

                  // Logo
                  Container(
                    width: 165,
                    height: 165,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: 0.08,
                          ),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),

                    child: ClipOval(
                      child: Image.asset(
                        'assets/logo.jpeg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // App name
                  const Text(
                    'CREATION CAR CARE',
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 5),

                  // Subtitle
                  const Text(
                    'DETAILING STUDIO',

                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.5,
                      color: Color(0xFFFF8A00),
                    ),
                  ),

                  const SizedBox(height: 35),

                  // Car
                  const CarCareIcon(),

                  const SizedBox(height: 35),

                  // Welcome
                  const Text(
                    'Welcome to Creation Car Care',
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF171717),
                    ),
                  ),

                  const SizedBox(height: 9),

                  // Description
                  const Text(
                    'Professional car detailing and care services',
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF667085),
                    ),
                  ),

                  const SizedBox(height: 38),

                  // Login and Sign Up
                  Row(
                    children: [

                      // Login
                      Expanded(
                        child: SizedBox(
                          height: 46,

                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const LoginScreen(),
                                ),
                              );
                            },

                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Color(0xFFFF8A00),
                                width: 1.4,
                              ),

                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(9),
                              ),
                            ),

                            child: const Text(
                              'LOGIN',

                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF222222),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 18),

                      // Sign Up
                      Expanded(
                        child: SizedBox(
                          height: 46,

                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const RegisterScreen(),
                                ),
                              );
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFFFF8A00),

                              foregroundColor: Colors.white,

                              elevation: 0,

                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(9),
                              ),
                            ),

                            child: const Text(
                              'SIGN UP',

                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Bottom text
                  const Text(
                    'Your car deserves the best care.',
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF667085),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}