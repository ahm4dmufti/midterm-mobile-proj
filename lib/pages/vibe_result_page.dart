import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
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
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final topVibe = context.watch<VibeProvider>().topVibe;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(appSpacing * 1.5),
        child: Column(
          children: [
            const Spacer(),

            // A big icon in two circles, like the onboarding pictures.
            Container(
              padding: const EdgeInsets.all(appSpacing),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: colors.outline),
              ),
              child: CircleAvatar(
                radius: 56,
                backgroundColor: colors.primary,
                child: Icon(
                  Icons.auto_awesome,
                  size: 48,
                  color: colors.onPrimary,
                ),
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
            const SizedBox(height: appSpacing * 2),

            // "YOUR VIBE" in small spaced capitals.
            Text(
              'your_vibe'.tr().toUpperCase(),
              style: TextStyle(
                color: colors.onSurfaceVariant,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: appSpacing / 2),

            // The vibe name in the big serif font, or a message if nothing was liked.
            Text(
              topVibe == null ? 'vibe_none'.tr() : topVibe.nameKey.tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.displaySmall?.copyWith(
                color: colors.primary,
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.3),

            const Spacer(),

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
