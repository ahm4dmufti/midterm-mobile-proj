import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/user_provider.dart';
import '../widgets/app_message.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/page_header.dart';
import '../widgets/switch_page_text.dart';
import 'home_page.dart';

// SignUpPage: makes a new Firebase account with name, email and password.
// It is a StatefulWidget only to keep the TextEditingControllers
// and close them in dispose(). The user and the errors live in UserProvider.
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  // Runs when "Sign up" is tapped.
  Future<void> signUp() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      showAppMessage(context, 'error_empty_fields');
      return;
    }
    if (passwordController.text != confirmController.text) {
      showAppMessage(context, 'error_password_match');
      return;
    }

    final userProvider = context.read<UserProvider>();
    final success = await userProvider.signUp(
      nameController.text.trim(),
      emailController.text.trim(),
      passwordController.text,
    );

    if (!mounted) return;
    if (success) {
      // Firebase logs the new user in right away, so we open Home.
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
        (route) => false,
      );
    } else {
      showAppMessage(context, userProvider.errorMessage!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // An empty AppBar gives us the Back arrow automatically.
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          appSpacing * 1.5,
          0,
          appSpacing * 1.5,
          appSpacing * 1.5,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeader(
              title: 'signup_title'.tr(),
              subtitle: 'signup_subtitle'.tr(),
            ),
            const SizedBox(height: appSpacing * 2),

            CustomTextField(
              hint: 'full_name'.tr(),
              icon: Icons.person_outline,
              controller: nameController,
            ),
            const SizedBox(height: appSpacing),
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
            const SizedBox(height: appSpacing),
            CustomTextField(
              hint: 'confirm_password'.tr(),
              icon: Icons.lock_reset,
              controller: confirmController,
              isPassword: true,
            ),
            const SizedBox(height: appSpacing * 1.5),

            CustomButton(text: 'sign_up'.tr(), onPressed: signUp),
            const SizedBox(height: appSpacing),

            // "Already have an account? Log in" -> goes back to Login with pop.
            Center(
              child: SwitchPageText(
                question: 'have_account'.tr(),
                linkText: 'login'.tr(),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
