import 'package:flutter/material.dart';

import '../app_style.dart';
import '../models/photo.dart';
import 'network_photo.dart';

// PhotoCard: one box in the Home grid with the picture, its name and its likes.
class PhotoCard extends StatelessWidget {
  // The photo this card shows.
  final Photo photo;

  // What happens when the card is tapped (Home opens the details page).
  final VoidCallback onTap;

  const PhotoCard({super.key, required this.photo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      // clipBehavior cuts the picture so it follows the card's rounded corners.
      clipBehavior: Clip.antiAlias,
      // InkWell makes the card tappable and shows a ripple effect.
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Expanded lets the picture take all the space above the texts.
            Expanded(child: NetworkPhoto(url: photo.smallUrl)),
            Padding(
              padding: const EdgeInsets.all(appSpacing / 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // The name on one line; "..." if it is too long.
                  Text(
                    photo.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  // The likes in our main color.
                  Text(
                    '♥ ${photo.likes}',
                    style: const TextStyle(color: mainColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
