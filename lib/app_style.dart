import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ===================================================================
// app_style.dart: the ONE place where the look of the app is decided.
// Every page reads its colors and fonts from the theme made here,
// so all pages look the same. Change a value here = the whole app changes.
// ===================================================================

// The ONE spacing size of the whole app (padding and gaps).
const double appSpacing = 16;

// The ONE corner roundness of cards and photos.
const double appRadius = 20;

// ----- The colors: a warm "vintage paper" palette -----

// Light mode: cream paper, espresso ink, terracotta and mustard.
const ColorScheme lightColors = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFFB5562F), // terracotta: buttons, icons, prices
  onPrimary: Colors.white, // text on top of terracotta
  secondary: Color(0xFFD9A441), // mustard: the second accent
  onSecondary: Color(0xFF2B2118),
  error: Color(0xFFB3261E),
  onError: Colors.white,
  surface: Color(0xFFF5EFE6), // cream: the page background
  onSurface: Color(0xFF2B2118), // espresso: the main text
  surfaceContainer: Color(0xFFEDE3D3), // a darker cream: cards and fields
  onSurfaceVariant: Color(0xFF7A6A58), // brown-grey: small texts
  outline: Color(0xFFCDBFAA), // thin borders
);

// Dark mode: the same idea, but espresso paper and cream ink.
const ColorScheme darkColors = ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFFE0874F),
  onPrimary: Color(0xFF2B1409),
  secondary: Color(0xFFE8B95A),
  onSecondary: Color(0xFF2B2118),
  error: Color(0xFFF2B8B5),
  onError: Color(0xFF601410),
  surface: Color(0xFF17120F),
  onSurface: Color(0xFFF1E6D6),
  surfaceContainer: Color(0xFF261F1A),
  onSurfaceVariant: Color(0xFFB8A894),
  outline: Color(0xFF4A3E34),
);

// The color of a button for each state: a bit darker when the mouse is on it
// (hovered) and darker again while it is pressed, so the user SEES it react.
WidgetStateProperty<Color> buttonColor(Color color) {
  return WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.pressed)) {
      return Color.alphaBlend(Colors.black26, color);
    }
    if (states.contains(WidgetState.hovered)) {
      return Color.alphaBlend(Colors.black12, color);
    }
    return color;
  });
}

// The shadow of a button for each state: it "lifts up" when hovered
// and goes back down flat when pressed, like a real button.
WidgetStateProperty<double> buttonShadow() {
  return WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.pressed)) return 1;
    if (states.contains(WidgetState.hovered)) return 6;
    return 0;
  });
}

// buildTheme: makes the full theme for light or dark, English or Arabic.
// MyApp calls it every time the settings change.
ThemeData buildTheme({required bool isDark, required bool isArabic}) {
  final colors = isDark ? darkColors : lightColors;
  final base = ThemeData(colorScheme: colors);

  // ----- The fonts -----
  // English: DM Sans for normal text and Playfair Display (a classic serif) for titles.
  // Arabic: Cairo for everything, because Playfair has no Arabic letters.
  TextTheme text = isArabic
      ? GoogleFonts.cairoTextTheme(base.textTheme)
      : GoogleFonts.dmSansTextTheme(base.textTheme);
  if (!isArabic) {
    text = text.copyWith(
      displaySmall: GoogleFonts.playfairDisplay(
        textStyle: text.displaySmall,
        fontWeight: FontWeight.w700,
      ),
      headlineLarge: GoogleFonts.playfairDisplay(
        textStyle: text.headlineLarge,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: GoogleFonts.playfairDisplay(
        textStyle: text.headlineMedium,
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: GoogleFonts.playfairDisplay(
        textStyle: text.headlineSmall,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: GoogleFonts.playfairDisplay(
        textStyle: text.titleLarge,
        fontWeight: FontWeight.w700,
      ),
    );
  }
  // Paint all the texts with our ink color.
  text = text.apply(bodyColor: colors.onSurface, displayColor: colors.onSurface);

  return base.copyWith(
    scaffoldBackgroundColor: colors.surface,
    textTheme: text,

    // App bars: no color block and no shadow, they blend into the page.
    appBarTheme: AppBarTheme(
      backgroundColor: colors.surface,
      foregroundColor: colors.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: text.titleLarge,
    ),

    // Cards: flat, rounded, a bit darker than the page.
    cardTheme: CardThemeData(
      color: colors.surfaceContainer,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(appRadius),
      ),
    ),

    // The main buttons: full width, tall, pill-shaped, terracotta.
    // copyWith adds the hover / pressed colors and shadows from above.
    elevatedButtonTheme: ElevatedButtonThemeData(
      style:
          ElevatedButton.styleFrom(
            foregroundColor: colors.onPrimary,
            shadowColor: colors.primary,
            minimumSize: const Size.fromHeight(56),
            shape: const StadiumBorder(),
            textStyle: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ).copyWith(
            backgroundColor: buttonColor(colors.primary),
            elevation: buttonShadow(),
          ),
    ),

    // The second buttons (like Google): the same shape, but only a border.
    // When hovered or pressed they fill with a soft color and the border
    // turns terracotta.
    outlinedButtonTheme: OutlinedButtonThemeData(
      style:
          OutlinedButton.styleFrom(
            foregroundColor: colors.onSurface,
            minimumSize: const Size.fromHeight(56),
            shape: const StadiumBorder(),
            textStyle: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ).copyWith(
            backgroundColor: WidgetStateProperty.resolveWith((states) {
              final active =
                  states.contains(WidgetState.hovered) ||
                  states.contains(WidgetState.pressed);
              return active ? colors.surfaceContainer : Colors.transparent;
            }),
            side: WidgetStateProperty.resolveWith((states) {
              final active =
                  states.contains(WidgetState.hovered) ||
                  states.contains(WidgetState.pressed);
              return BorderSide(
                color: active ? colors.primary : colors.outline,
                width: active ? 2 : 1,
              );
            }),
          ),
    ),

    // Text fields: filled boxes with no border, terracotta border when typing.
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.surfaceContainer,
      prefixIconColor: colors.primary,
      hintStyle: TextStyle(color: colors.onSurfaceVariant),
      contentPadding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: appSpacing,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colors.primary, width: 2),
      ),
    ),

    // Messages at the bottom: floating and rounded.
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: colors.onSurface,
      contentTextStyle: text.bodyMedium?.copyWith(color: colors.surface),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // Spinners and progress bars in terracotta.
    progressIndicatorTheme: ProgressIndicatorThemeData(color: colors.primary),
  );
}
