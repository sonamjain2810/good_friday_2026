import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'utils/SizeConfig.dart';

class AppTheme {
  // default constructor
  AppTheme._();

  // =========================
  // LIGHT THEME COLORS
  // =========================
  static const Color _lightIconColor = Colors.grey;
  static final Color _lightPrimaryColor = Colors.orange[50]!;
  static final Color _lightPrimaryVariantColor = Colors.brown[700]!;
  static const Color _lightSecondaryColor = Colors.grey;
  static final Color _lightOnPrimaryColor = Colors.orange[700]!;
  static final Color _lightPrimaryIconThemeColor = Colors.brown[700]!;
  static const Color _lightButtonTextColor = Colors.white;
  static final Color _lightButtonColor = Colors.orange[800]!;
  static final Color _lightButtonSplashColor = Colors.deepPurple;
  static final Color _lightAppBarTextColor = Colors.orange[800]!;
  static const Color _lightDividerColor = Colors.black;
  static final Color _lightCardColor = Colors.brown[700]!;
  static const Color _lightShadowColor = Colors.grey;

  // =========================
  // DARK THEME COLORS
  // =========================
  static const Color _darkIconColor = Colors.white;
  static const Color _darkPrimaryColor = Colors.black;
  static final Color _darkPrimaryVariantColor = Colors.grey[800]!;
  static const Color _darkSecondaryColor = Colors.white;
  static const Color _darkOnPrimaryColor = Colors.white;
  static const Color _darkPrimaryIconThemeColor = Colors.red;
  static const Color _darkButtonTextColor = Colors.white;
  static const Color _darkButtonColor = Colors.red;
  static const Color _darkButtonSplashColor = Colors.greenAccent;
  static const Color _darkAppBarTextColor = Colors.white;
  static const Color _darkDividerColor = Colors.white;
  static const Color _darkCardColor = Colors.grey;
  static const Color _darkShadowColor = Colors.white70;

  // =========================
  // LIGHT TEXT STYLES
  // =========================

  // AppBar text style
  static final TextStyle _lightAppBarHeadline1TextStyle = TextStyle(
    color: _lightAppBarTextColor,
  );

  // Button text Styling
  static final TextStyle _lightButtonTextTextStyle = TextStyle(
    fontSize: 1.56 * SizeConfig.textMultiplier,
    color: _lightButtonTextColor,
  );

  // Text headline styling
  static final TextStyle _lightScreenHeading1TextStyle = TextStyle(
    fontSize: 3.12 * SizeConfig.textMultiplier,
    fontWeight: FontWeight.normal,
    color: _lightOnPrimaryColor,
    letterSpacing: 1.4,
  );

  // Text bodyText1 styling
  static final TextStyle _lightScreenBodyText1TextStyle = TextStyle(
    fontSize: 2.23 * SizeConfig.textMultiplier,
    color: _lightOnPrimaryColor,
    letterSpacing: .5,
  );

  // Text bodyText2 styling
  static final TextStyle _lightScreenBodyText2TextStyle = TextStyle(
    fontSize: 2 * SizeConfig.textMultiplier,
    color: _lightPrimaryColor,
    letterSpacing: .5,
  );

  static final TextStyle _lightScreenSubTitle1TextStyle = TextStyle(
    fontSize: 1.79 * SizeConfig.textMultiplier,
    color: _lightOnPrimaryColor,
    letterSpacing: .3,
  );

  static final TextStyle _lightScreenSubTitle2TextStyle = TextStyle(
    fontSize: 1.60 * SizeConfig.textMultiplier,
    color: _lightOnPrimaryColor,
    letterSpacing: .10,
  );

  static final TextTheme _lightTextTheme = TextTheme(
    displayLarge: GoogleFonts.flavors(textStyle: _lightScreenHeading1TextStyle),
    bodyLarge: GoogleFonts.ptSans(textStyle: _lightScreenBodyText1TextStyle),
    bodyMedium: GoogleFonts.ptSans(textStyle: _lightScreenBodyText2TextStyle),
    titleMedium: GoogleFonts.ptSans(textStyle: _lightScreenSubTitle1TextStyle),
    titleSmall: GoogleFonts.ptSans(textStyle: _lightScreenSubTitle2TextStyle),
    labelLarge: GoogleFonts.ptSans(textStyle: _lightButtonTextTextStyle),
  );

  static final InputDecorationTheme _lightInputDecorationTheme =
      InputDecorationTheme(
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: _lightPrimaryVariantColor),
      borderRadius: BorderRadius.circular(20.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: _lightPrimaryVariantColor),
    ),
    hintStyle: GoogleFonts.ptSans(textStyle: _lightScreenBodyText1TextStyle),
    contentPadding:
        const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
  );

  static final ButtonThemeData _lightButtonThemeData = ButtonThemeData(
    textTheme: ButtonTextTheme.primary,
    buttonColor: _lightButtonColor,
    splashColor: _lightButtonSplashColor,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
  );

  static final CardThemeData _lightCardTheme = CardThemeData(
    elevation: 6.0,
    color: _lightCardColor,
    shadowColor: _lightShadowColor,
  );

  // =========================
  // DARK TEXT STYLES
  // =========================

  static final TextStyle _darkAppBarHeadline1TextStyle =
      _lightAppBarHeadline1TextStyle.copyWith(
    color: _darkAppBarTextColor,
  );

  static final TextStyle _darkScreenHeading1TextStyle =
      _lightScreenHeading1TextStyle.copyWith(
    color: _darkOnPrimaryColor,
  );

  static final TextStyle _darkScreenBodyText1TextStyle =
      _lightScreenBodyText1TextStyle.copyWith(
    color: _darkOnPrimaryColor,
  );

  static final TextStyle _darkScreenSubTitle1TextStyle =
      _lightScreenSubTitle1TextStyle.copyWith(
    color: _darkOnPrimaryColor,
  );

  static final TextStyle _darkScreenSubTitle2TextStyle =
      _lightScreenSubTitle2TextStyle.copyWith(
    color: _darkOnPrimaryColor,
  );

  static final TextStyle _darkButtonTextTextStyle =
      _lightButtonTextTextStyle.copyWith(
    color: _darkButtonTextColor,
  );

  static final TextTheme _darkTextTheme = TextTheme(
    displayLarge: GoogleFonts.oswald(textStyle: _darkScreenHeading1TextStyle),
    bodyLarge: GoogleFonts.ptSans(textStyle: _darkScreenBodyText1TextStyle),
    titleMedium: GoogleFonts.ptSans(textStyle: _darkScreenSubTitle1TextStyle),
    titleSmall: GoogleFonts.ptSans(textStyle: _darkScreenSubTitle2TextStyle),
    labelLarge: GoogleFonts.ptSans(textStyle: _darkButtonTextTextStyle),
  );

  static final InputDecorationTheme _darkInputDecorationTheme =
      InputDecorationTheme(
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: _darkPrimaryVariantColor),
      borderRadius: BorderRadius.circular(20.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: _darkPrimaryVariantColor),
    ),
    hintStyle: GoogleFonts.ptSans(textStyle: _darkScreenBodyText1TextStyle),
    contentPadding:
        const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
  );

  static final ButtonThemeData _darkButtonThemeData =
      _lightButtonThemeData.copyWith(
    buttonColor: _darkButtonColor,
    splashColor: _darkButtonSplashColor,
  );

  static final CardThemeData _darkCardTheme = CardThemeData(
    elevation: 6.0,
    color: _darkCardColor,
    shadowColor: _darkShadowColor,
  );

  // =========================
  // LIGHT THEME
  // =========================
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: _lightPrimaryColor,

    appBarTheme: AppBarTheme(
      backgroundColor: _lightPrimaryVariantColor,
      elevation: 8.0,
      iconTheme: IconThemeData(
        color: _lightPrimaryColor,
      ),
      titleTextStyle:
          GoogleFonts.flavors(textStyle: _lightAppBarHeadline1TextStyle),
      toolbarTextStyle:
          GoogleFonts.flavors(textStyle: _lightAppBarHeadline1TextStyle),
    ),

    colorScheme: ColorScheme.light(
      primary: _lightPrimaryColor,
      secondary: _lightSecondaryColor,
      surface: _lightPrimaryColor,
      onPrimary: _lightOnPrimaryColor,
    ),

    iconTheme: const IconThemeData(
      color: _lightIconColor,
    ),

    primaryIconTheme: IconThemeData(
      color: _lightPrimaryIconThemeColor,
    ),

    textTheme: _lightTextTheme,
    buttonTheme: _lightButtonThemeData,

    // Drawer Color
    canvasColor: _lightPrimaryColor,

    // Divider Color
    dividerColor: _lightDividerColor,

    // Card Color
    cardTheme: _lightCardTheme,

    inputDecorationTheme: _lightInputDecorationTheme,

    // cursor color
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: _lightPrimaryVariantColor,
      selectionColor: _lightPrimaryVariantColor.withOpacity(0.3),
      selectionHandleColor: _lightPrimaryVariantColor,
    ),
  );

  // =========================
  // DARK THEME
  // =========================
  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: _darkPrimaryColor,

    appBarTheme: AppBarTheme(
      backgroundColor: _darkPrimaryVariantColor,
      elevation: 8.0,
      iconTheme: const IconThemeData(
        color: _darkOnPrimaryColor,
      ),
      titleTextStyle:
          GoogleFonts.lobster(textStyle: _darkAppBarHeadline1TextStyle),
      toolbarTextStyle:
          GoogleFonts.lobster(textStyle: _darkAppBarHeadline1TextStyle),
    ),

    colorScheme: const ColorScheme.dark(
      primary: _darkPrimaryColor,
      secondary: _darkSecondaryColor,
      surface: _darkPrimaryColor,
      onPrimary: _darkOnPrimaryColor,
    ),

    iconTheme: const IconThemeData(
      color: _darkIconColor,
    ),

    primaryIconTheme: const IconThemeData(
      color: _darkPrimaryIconThemeColor,
    ),

    textTheme: _darkTextTheme,
    buttonTheme: _darkButtonThemeData,

    // Drawer Color
    canvasColor: _darkPrimaryColor,

    // Divider Color
    dividerColor: _darkDividerColor,

    // Card theme
    cardTheme: _darkCardTheme,

    inputDecorationTheme: _darkInputDecorationTheme,

    // cursor color
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: _darkPrimaryVariantColor,
      selectionColor: _darkPrimaryVariantColor.withOpacity(0.3),
      selectionHandleColor: _darkPrimaryVariantColor,
    ),
  );

  static Color hexToColor(String code) {
    return Color(
      int.parse(code.substring(1, 7), radix: 16) + 0xFF000000,
    );
  }
}
