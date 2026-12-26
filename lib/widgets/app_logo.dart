import 'package:flutter/material.dart';

// AppLogo: the logo picture inside a circle with a thin ring around it,
// like an old stamp. We use it on the Splash, Login and Sign up pages.
class AppLogo extends StatelessWidget {
  // How big the logo is (width and height).
  final double size;

  // The color of the ring. If null, we use the theme's main color.
  final Color? ringColor;

  const AppLogo({super.key, this.size = 100, this.ringColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: ringColor ?? Theme.of(context).colorScheme.primary,
          width: 2,
        ),
      ),
      // ClipOval cuts the picture into a circle.
      child: ClipOval(
        child: Image.asset(
          'assets/images/logo.jpg',
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
