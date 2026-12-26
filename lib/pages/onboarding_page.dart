import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:introduction_screen/introduction_screen.dart';

import 'login_page.dart';

// OnboardingPage: 3 intro pages made with the introduction_screen package.
// Each page has a big icon, a title and a short text.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  // This function opens the Login page.
  // We call it from both the Skip button and the Done button.
  void goToLogin(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  // The picture of one page: an icon inside two circles, like an old stamp.
  Widget buildIcon(BuildContext context, IconData icon) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.surfaceContainer,
        border: Border.all(color: colors.outline),
      ),
      child: Center(
        child: CircleAvatar(
          radius: 70,
          backgroundColor: colors.primary,
          child: Icon(icon, size: 64, color: colors.onPrimary),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    // The style of the 3 pages: serif title, soft body text.
    final decoration = PageDecoration(
      titleTextStyle: theme.textTheme.headlineMedium!,
      bodyTextStyle: theme.textTheme.bodyLarge!.copyWith(
        color: colors.onSurfaceVariant,
      ),
      imagePadding: const EdgeInsets.only(top: 48),
      pageColor: colors.surface,
    );

    return IntroductionScreen(
      globalBackgroundColor: colors.surface,
      pages: [
        PageViewModel(
          title: 'onboarding1_title'.tr(),
          body: 'onboarding1_body'.tr(),
          image: buildIcon(context, Icons.photo_camera_back),
          decoration: decoration,
        ),
        PageViewModel(
          title: 'onboarding2_title'.tr(),
          body: 'onboarding2_body'.tr(),
          image: buildIcon(context, Icons.auto_awesome),
          decoration: decoration,
        ),
        PageViewModel(
          title: 'onboarding3_title'.tr(),
          body: 'onboarding3_body'.tr(),
          image: buildIcon(context, Icons.lock_open),
          decoration: decoration,
        ),
      ],

      showSkipButton: true,
      skip: Text(
        'skip'.tr(),
        style: TextStyle(color: colors.onSurfaceVariant),
      ),
      next: Icon(Icons.arrow_forward, color: colors.primary),
      done: Text(
        'done'.tr(),
        style: TextStyle(color: colors.primary, fontWeight: FontWeight.bold),
      ),

      // What happens when the user taps Skip or Done: open the Login page.
      onSkip: () => goToLogin(context),
      onDone: () => goToLogin(context),

      // The dots at the bottom: the current one is a long terracotta pill.
      dotsDecorator: DotsDecorator(
        color: colors.outline,
        activeColor: colors.primary,
        activeSize: const Size(24, 10),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }
}
