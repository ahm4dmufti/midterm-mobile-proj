import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../app_style.dart';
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

  // The picture of one page: a big icon inside a light circle.
  Widget buildIcon(IconData icon) {
    return CircleAvatar(
      radius: 90,
      backgroundColor: mainColor.withValues(alpha: 0.15),
      child: Icon(icon, size: 90, color: mainColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      // The list of our 3 pages.
      pages: [
        PageViewModel(
          title: 'onboarding1_title'.tr(),
          body: 'onboarding1_body'.tr(),
          image: buildIcon(Icons.photo_library),
        ),
        PageViewModel(
          title: 'onboarding2_title'.tr(),
          body: 'onboarding2_body'.tr(),
          image: buildIcon(Icons.auto_awesome),
        ),
        PageViewModel(
          title: 'onboarding3_title'.tr(),
          body: 'onboarding3_body'.tr(),
          image: buildIcon(Icons.lock_open),
        ),
      ],

      // Show the Skip button on the first pages.
      showSkipButton: true,
      // The texts of the three buttons (from the translation files).
      skip: Text('skip'.tr(), style: const TextStyle(color: mainColor)),
      next: Text('next'.tr(), style: const TextStyle(color: mainColor)),
      done: Text(
        'done'.tr(),
        style: const TextStyle(color: mainColor, fontWeight: FontWeight.bold),
      ),

      // What happens when the user taps Skip or Done: open the Login page.
      onSkip: () => goToLogin(context),
      onDone: () => goToLogin(context),

      // The little dots at the bottom: the current page dot is in our main color.
      dotsDecorator: const DotsDecorator(activeColor: mainColor),
    );
  }
}
