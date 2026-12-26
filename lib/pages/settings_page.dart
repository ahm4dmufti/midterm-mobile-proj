import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/settings_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/custom_button.dart';
import 'login_page.dart';

// SettingsPage: dark mode, Arabic / English, and Log out.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: the page builds again when the settings change.
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr())),
      body: Padding(
        padding: const EdgeInsets.all(appSpacing),
        child: Column(
          children: [
            // ----- Dark mode -----
            Card(
              child: SwitchListTile(
                secondary: const Icon(Icons.dark_mode, color: mainColor),
                title: Text('dark_mode'.tr()),
                activeThumbColor: mainColor,
                value: settings.isDark,
                // The provider saves the new value and calls notifyListeners(),
                // then MyApp builds again with the dark theme.
                onChanged: (value) => settings.changeTheme(value),
              ),
            ),
            const SizedBox(height: appSpacing),

            // ----- Language -----
            Card(
              child: Padding(
                padding: const EdgeInsets.all(appSpacing),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.language, color: mainColor),
                        const SizedBox(width: appSpacing),
                        Text(
                          'language'.tr(),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: appSpacing),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: 'english'.tr(),
                            onPressed: () =>
                                settings.changeLanguage(context, 'en'),
                          ),
                        ),
                        const SizedBox(width: appSpacing),
                        Expanded(
                          child: CustomButton(
                            text: 'arabic'.tr(),
                            onPressed: () =>
                                settings.changeLanguage(context, 'ar'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: appSpacing),

            // ----- Log out -----
            Card(
              child: ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: Text(
                  'logout'.tr(),
                  style: const TextStyle(color: Colors.red),
                ),
                onTap: () async {
                  await context.read<UserProvider>().logout();
                  if (!context.mounted) return;
                  // Open Login and remove all the other pages,
                  // so Back cannot go back to Home after logging out.
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                    (route) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
