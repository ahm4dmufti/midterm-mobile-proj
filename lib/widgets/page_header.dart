import 'package:flutter/material.dart';

import '../app_style.dart';

// PageHeader: a big serif title with a small soft line under it.
// We use it at the top of the Login and Sign up pages.
class PageHeader extends StatelessWidget {
  // The big text, for example "Welcome back".
  final String title;

  // The small text under it, for example "Log in to continue".
  final String subtitle;

  const PageHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      // Start = left in English, right in Arabic.
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.headlineLarge),
        const SizedBox(height: appSpacing / 2),
        Text(
          subtitle,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
