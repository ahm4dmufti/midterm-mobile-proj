import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/vibe_provider.dart';
import '../widgets/custom_button.dart';
import 'vibe_page.dart';

// VibeResultPage: shows the user's vibe (the vibe they liked the most).
class VibeResultPage extends StatelessWidget {
  const VibeResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final topVibe = context.watch<VibeProvider>().topVibe;

    return Scaffold(
      appBar: AppBar(title: Text('your_vibe'.tr())),
      body: Padding(
        padding: const EdgeInsets.all(appSpacing),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('your_vibe'.tr(), style: const TextStyle(fontSize: 18)),
            const SizedBox(height: appSpacing),
            // The vibe name, or a message if the user liked nothing.
            Text(
              topVibe == null ? 'vibe_none'.tr() : topVibe.nameKey.tr(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),
            const SizedBox(height: appSpacing * 2),
            // Play again: start a new game and go back to the Vibe page.
            CustomButton(
              text: 'try_again'.tr(),
              onPressed: () {
                context.read<VibeProvider>().startQuiz();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const VibePage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
