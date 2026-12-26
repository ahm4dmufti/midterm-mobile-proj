import 'package:flutter/material.dart';

// CustomButton: our main full-width button.
// Its color, height and pill shape come from elevatedButtonTheme in app_style.dart,
// so every CustomButton in the app looks exactly the same.
class CustomButton extends StatelessWidget {
  // The words written on the button.
  final String text;

  // The function that runs when the user taps the button.
  final VoidCallback onPressed;

  const CustomButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, child: Text(text));
  }
}
