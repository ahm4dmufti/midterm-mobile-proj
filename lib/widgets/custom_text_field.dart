import 'package:flutter/material.dart';

// CustomTextField: our own input box with an icon and a hint.
// Its look (filled box, rounded corners, colors) comes from
// inputDecorationTheme in app_style.dart.
class CustomTextField extends StatelessWidget {
  // The grey text shown inside the box before the user types.
  final String hint;

  // The small icon at the start of the box.
  final IconData icon;

  // The controller lets the page READ what the user typed (controller.text).
  final TextEditingController controller;

  // If true, the text is hidden with dots (for passwords).
  final bool isPassword;

  const CustomTextField({
    super.key,
    required this.hint,
    required this.icon,
    required this.controller,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(hintText: hint, prefixIcon: Icon(icon)),
    );
  }
}
