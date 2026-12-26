import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/user_provider.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_message.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/page_header.dart';
import '../widgets/switch_page_text.dart';
import 'home_page.dart';
import 'signup_page.dart';

// LoginPage: log in with email and password, or with Google, using Firebase.
// It is a StatefulWidget only to keep the two TextEditingControllers
// and close them in dispose(). The user and the errors live in UserProvider.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // The controllers hold what the user types in each field.
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // After logging in: open Home and remove all the pages before it,
  // so Back on Home does not go back to Login.
  void openHomeOrShowError(bool success) {
    if (success) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
        (route) => false,
      );
    } else {
      showAppMessage(context, context.read<UserProvider>().errorMessage!);
    }
  }

  // Runs when "Log in" is tapped.
  Future<void> login() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      showAppMessage(context, 'error_empty_fields');
      return;
    }
    // read = use the provider without listening (we are in a function, not build).
    final success = await context.read<UserProvider>().login(
      emailController.text.trim(),
      passwordController.text,
    );
    // After "await" the page might be closed, so check it is still here.
    if (!mounted) return;
    openHomeOrShowError(success);
  }

  // Runs when "Continue with Google" is tapped.
  Future<void> loginWithGoogle() async {
    final success = await context.read<UserProvider>().signInWithGoogle();
    if (!mounted) return;
    openHomeOrShowError(success);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        // SingleChildScrollView lets the page scroll when the keyboard opens.
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(appSpacing * 1.5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: appSpacing),
              const AppLogo(size: 64),
              const SizedBox(height: appSpacing * 2),

              PageHeader(
                title: 'login_title'.tr(),
                subtitle: 'login_subtitle'.tr(),
              ),
              const SizedBox(height: appSpacing * 2),

              CustomTextField(
                hint: 'email'.tr(),
                icon: Icons.mail_outline,
                controller: emailController,
              ),
              const SizedBox(height: appSpacing),
              CustomTextField(
                hint: 'password'.tr(),
                icon: Icons.lock_outline,
                controller: passwordController,
                isPassword: true,
              ),
              const SizedBox(height: appSpacing * 1.5),

              CustomButton(text: 'login'.tr(), onPressed: login),
              const SizedBox(height: appSpacing * 1.5),

              // ——— or ———
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: appSpacing),
                    child: Text(
                      'or'.tr(),
                      style: TextStyle(color: colors.onSurfaceVariant),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: appSpacing * 1.5),

              // Continue with Google (the bonus). Its look comes from outlinedButtonTheme.
              OutlinedButton.icon(
                onPressed: loginWithGoogle,
                icon: const Text(
                  'G',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4285F4),
                  ),
                ),
                label: Text('continue_google'.tr()),
              ),
              const SizedBox(height: appSpacing),

              // "Don't have an account? Sign up" -> opens the Sign up page.
              Center(
                child: SwitchPageText(
                  question: 'no_account'.tr(),
                  linkText: 'sign_up'.tr(),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpPage(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
