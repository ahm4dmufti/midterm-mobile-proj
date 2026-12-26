import 'package:flutter/material.dart';

import '../app_style.dart';
import '../models/photo.dart';
import 'network_photo.dart';

// PhotoCard: one photo in the Home grid. The picture fills the whole card,
// a dark fade at the bottom makes the white title easy to read,
// and a small badge at the top shows the likes.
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
        // Stack puts widgets on top of each other: picture, fade, texts.
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. The picture.
            NetworkPhoto(url: photo.smallUrl),

            // 2. The fade: see-through at the top, dark at the bottom.
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.5, 1],
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
            ),

            // 3. The likes badge in the top corner.
            PositionedDirectional(
              top: appSpacing / 2,
              end: appSpacing / 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black45,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '♥ ${photo.likes}',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),

            // 4. The title at the bottom, at most 2 lines.
            PositionedDirectional(
              start: appSpacing * 0.75,
              end: appSpacing * 0.75,
              bottom: appSpacing * 0.75,
              child: Text(
                photo.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
