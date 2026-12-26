import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../app_style.dart';
import '../widgets/app_logo.dart';
import 'onboarding_page.dart';

// SplashScreen: the first page. It shows the logo and the app name
// with a small animation, then after 3 seconds it opens the onboarding.
// It is a StatefulWidget only because we need initState() to start the timer.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // initState runs one time, when the page first opens.
  @override
  void initState() {
    super.initState();
    // Wait 3 seconds, then go to the onboarding page.
    Future.delayed(const Duration(seconds: 3), () {
      // If the page was closed during the 3 seconds, stop here.
      if (!mounted) return;
      // pushReplacement opens the next page and REMOVES the splash,
      // so pressing Back later does not show the splash again.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        // The background: dark espresso at the top, terracotta at the bottom.
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [const Color(0xFF2B2118), theme.colorScheme.primary],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // The logo: fades in and grows from small to normal size.
            const AppLogo(size: 130, ringColor: Colors.white)
                .animate()
                .fadeIn(duration: 800.ms)
                .scale(duration: 800.ms, curve: Curves.easeOutBack),

            const SizedBox(height: appSpacing * 1.5),

            // The app name in the big serif font: fades in and slides up.
            Text(
              'app_name'.tr(),
              style: theme.textTheme.displaySmall?.copyWith(
                color: Colors.white,
              ),
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.4),

            const SizedBox(height: appSpacing / 2),

            // The slogan in small capital letters with space between them.
            Text(
              'app_slogan'.tr().toUpperCase(),
              style: const TextStyle(
                color: Colors.white70,
                letterSpacing: 4,
              ),
            ).animate().fadeIn(delay: 1000.ms),
          ],
        ),
      ),
    );
  }
}
