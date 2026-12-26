import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_style.dart';
import 'firebase_options.dart';
import 'pages/splash_screen.dart';
import 'providers/photo_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/user_provider.dart';
import 'providers/vibe_provider.dart';

// main() is the first function that runs when the app starts.
// It is "async" because we must wait for Firebase and the translations to load.
void main() async {
  // Make sure Flutter is ready before we do any setup.
  WidgetsFlutterBinding.ensureInitialized();
  // Connect the app to our Firebase project (the settings are in firebase_options.dart).
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Load the easy_localization package (Arabic / English).
  await EasyLocalization.ensureInitialized();

  runApp(
    // EasyLocalization wraps the whole app so every page can use .tr().
    EasyLocalization(
      // The two languages our app supports.
      supportedLocales: const [Locale('en'), Locale('ar')],
      // The folder where en.json and ar.json are.
      path: 'assets/translations',
      // If something goes wrong, use English.
      fallbackLocale: const Locale('en'),
      // MultiProvider puts our 4 providers ABOVE the whole app,
      // so every page can read them with context.watch / context.read.
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => UserProvider()),
          // "..loadPhotos()" creates the provider AND starts loading the photos.
          // Providers are lazy: this runs the first time a page reads it (the Home page).
          ChangeNotifierProvider(
            create: (context) => PhotoProvider()..loadPhotos(),
          ),
          ChangeNotifierProvider(create: (context) => VibeProvider()),
          ChangeNotifierProvider(create: (context) => SettingsProvider()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

// MyApp: the root widget of the app. It sets the theme, language and first page.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // watch = read the SettingsProvider AND build again when it calls notifyListeners().
    // So when the user flips dark mode, this build() runs again with the new value.
    final settings = context.watch<SettingsProvider>();

    return MaterialApp(
      // Hide the red "DEBUG" banner in the corner.
      debugShowCheckedModeBanner: false,
      title: 'app_name'.tr(),
      // These 3 lines connect MaterialApp to easy_localization,
      // so the app knows the current language and flips to right-to-left for Arabic.
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      // The light theme: all default colors are made from our one main color.
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: mainColor)),
      // The dark theme: the same main color, but with dark backgrounds.
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: mainColor,
          brightness: Brightness.dark,
        ),
      ),
      // Which of the two themes to use, based on the provider.
      themeMode: settings.isDark ? ThemeMode.dark : ThemeMode.light,
      // The first page that opens.
      home: const SplashScreen(),
    );
  }
}
