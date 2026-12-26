import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/vibe_provider.dart';
import '../widgets/network_photo.dart';
import 'vibe_result_page.dart';

// VibePage: shows random vintage photos one by one. The user taps the heart
// (like) or the X (skip). After the last photo we open the result page.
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
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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

          // 4. The question, the progress, the photo and the two buttons.
          return Padding(
            padding: const EdgeInsets.all(appSpacing),
            child: Column(
              children: [
                // "Do you like this one?"   "3 / 12"
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'vibe_question'.tr(),
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    Text(
                      '${vibe.currentNumber} / ${vibe.total}',
                      style: TextStyle(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: appSpacing / 2),
                // The bar fills up as the user goes through the photos.
                LinearProgressIndicator(
                  value: vibe.currentNumber / vibe.total,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                  backgroundColor: colors.surfaceContainer,
                ),
                const SizedBox(height: appSpacing),

                // The photo takes all the space that is left.
                // animate(key: ...) replays the animation for every new photo.
                Expanded(
                  child:
                      NetworkPhoto(
                            url: current.photo.regularUrl,
                            borderRadius: 28,
                          )
                          .animate(key: ValueKey(current.photo.id))
                          .fadeIn(duration: 300.ms)
                          .scaleXY(begin: 0.94, curve: Curves.easeOut),
                ),
                const SizedBox(height: appSpacing * 1.5),

                // X (skip) and heart (like).
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton.outlined(
                      iconSize: 36,
                      padding: const EdgeInsets.all(18),
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        vibe.skip();
                        openResultIfFinished(context, vibe);
                      },
                    ),
                    IconButton.filled(
                      iconSize: 44,
                      padding: const EdgeInsets.all(22),
                      icon: const Icon(Icons.favorite),
                      onPressed: () {
                        vibe.like();
                        openResultIfFinished(context, vibe);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: appSpacing),
              ],
            ),
          );
        },
      ),
    );
  }
}
