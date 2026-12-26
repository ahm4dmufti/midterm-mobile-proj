import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../app_style.dart';

// VibeBanner: the big colored box at the top of Home that opens the Vibe page.
class VibeBanner extends StatelessWidget {
  // What happens when the banner is tapped.
  final VoidCallback onTap;

  const VibeBanner({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(appRadius),
      // Ink (not Container) paints the gradient UNDER the InkWell ripple,
      // so the user sees the ripple and the hover color on the banner.
      child: Ink(
        padding: const EdgeInsets.all(appSpacing * 1.25),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(appRadius),
          // A soft mix from terracotta to mustard.
          gradient: LinearGradient(
            colors: [colors.primary, colors.secondary],
          ),
        ),
        child: Row(
          children: [
            // Expanded = the texts take all the width the arrow does not use.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'find_your_vibe'.tr(),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'vibe_banner_body'.tr(),
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(width: appSpacing),
            // A white circle with an arrow inside.
            const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.auto_awesome, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
