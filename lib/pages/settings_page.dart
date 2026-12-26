import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/settings_provider.dart';
import '../providers/user_provider.dart';
import 'login_page.dart';

// SettingsPage: dark mode, Arabic / English, and Log out.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    // watch: the page builds again when the settings change.
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr())),
      body: ListView(
        padding: const EdgeInsets.all(appSpacing),
        children: [
          // ----- Language and dark mode, together in one card -----
          Card(
            child: Column(
              children: [
                // Language: two joined buttons "EN | ع", the chosen one is filled.
                ListTile(
                  leading: Icon(Icons.translate, color: colors.primary),
                  title: Text('language'.tr()),
                  trailing: SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(value: 'en', label: Text('EN')),
                      ButtonSegment(value: 'ar', label: Text('ع')),
                    ],
                    selected: {settings.languageCode},
                    onSelectionChanged: (selection) {
                      settings.changeLanguage(context, selection.first);
                    },
                  ),
                ),
                const Divider(height: 1, indent: appSpacing, endIndent: appSpacing),

                // Dark mode switch.
                SwitchListTile(
                  secondary: Icon(Icons.dark_mode_outlined, color: colors.primary),
                  title: Text('dark_mode'.tr()),
                  value: settings.isDark,
                  // The provider saves the new value and calls notifyListeners(),
                  // then MyApp builds again with the dark theme.
                  onChanged: (value) => settings.changeTheme(value),
                ),
              ],
            ),
          ),
          const SizedBox(height: appSpacing),

          // ----- Log out -----
          Card(
            child: ListTile(
              leading: Icon(Icons.logout, color: colors.error),
              title: Text(
                'logout'.tr(),
                style: TextStyle(color: colors.error),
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
    );
  }
}
