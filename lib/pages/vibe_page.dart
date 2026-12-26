import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/vibe_provider.dart';
import '../widgets/network_photo.dart';
import 'vibe_result_page.dart';

// VibePage: shows random photos one by one. The user taps the heart (like)
// or the X (skip). After the last photo we open the result page.
class VibePage extends StatelessWidget {
  const VibePage({super.key});

  // Runs after every tap: if that was the last photo, open the result.
  // pushReplacement so Back on the result page goes to Home.
  void openResultIfFinished(BuildContext context, VibeProvider vibe) {
    if (vibe.isFinished) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const VibeResultPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('find_your_vibe'.tr())),
      body: Consumer<VibeProvider>(
        builder: (context, vibe, child) {
          // 1. Getting the photos: the spinner.
          if (vibe.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Failed: the error message.
          if (vibe.errorMessage != null) {
            return Center(child: Text(vibe.errorMessage!.tr()));
          }

          // 3. The game just finished: show nothing (the result page opens).
          final current = vibe.currentPhoto;
          if (current == null) return const SizedBox();

          // 4. The counter, the photo and the two buttons.
          return Padding(
            padding: const EdgeInsets.all(appSpacing),
            child: Column(
              children: [
                Text(
                  '${vibe.currentNumber} / ${vibe.total}',
                  style: const TextStyle(fontSize: 18, color: mainColor),
                ),
                const SizedBox(height: appSpacing),
                Expanded(
                  child: NetworkPhoto(
                    // The key makes Flutter show the new picture
                    // instead of keeping the old one while it loads.
                    key: ValueKey(current.photo.id),
                    url: current.photo.regularUrl,
                    borderRadius: 16,
                  ),
                ),
                const SizedBox(height: appSpacing),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // X = skip.
                    IconButton.filled(
                      iconSize: 40,
                      icon: const Icon(Icons.close),
                      style: IconButton.styleFrom(backgroundColor: Colors.grey),
                      onPressed: () {
                        vibe.skip();
                        openResultIfFinished(context, vibe);
                      },
                    ),
                    // Heart = like.
                    IconButton.filled(
                      iconSize: 40,
                      icon: const Icon(Icons.favorite),
                      style: IconButton.styleFrom(backgroundColor: mainColor),
                      onPressed: () {
                        vibe.like();
                        openResultIfFinished(context, vibe);
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
