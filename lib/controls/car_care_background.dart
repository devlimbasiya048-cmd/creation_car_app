import 'package:flutter/material.dart';
import '../resources/app_colors.dart';

class CarCareBackground extends StatelessWidget {
  final Widget child;

  const CarCareBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.backgroundTop,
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
      child: SafeArea(child: child),
    );
  }
}
