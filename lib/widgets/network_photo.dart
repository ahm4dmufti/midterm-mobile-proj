import 'package:flutter/material.dart';

// NetworkPhoto: shows a picture from the internet with rounded corners,
// and a spinner while it is downloading.
// We use it on Home, Details and the Vibe page.
class NetworkPhoto extends StatelessWidget {
  // The link of the picture.
  final String url;

  // How round the corners are (0 = square corners).
  final double borderRadius;

  const NetworkPhoto({super.key, required this.url, this.borderRadius = 0});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.network(
        url,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        // progress == null means the picture finished downloading.
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
