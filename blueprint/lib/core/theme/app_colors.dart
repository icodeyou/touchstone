import 'package:flutter/material.dart';

/// Convenience re-exports: a single `core/theme/app_colors.dart` import gives
/// the theme tokens, the theme data, the shared widgets and `Gap`.
export 'package:gap/gap.dart' show Gap;
export 'package:touchstone/core/theme/theme_data.dart';
export 'package:touchstone/shared/widgets/app_button.dart';
export 'package:touchstone/shared/widgets/app_error_view.dart';
export 'package:touchstone/shared/widgets/app_loader.dart';
export 'package:touchstone/shared/widgets/app_text.dart';
export 'package:touchstone/shared/widgets/init.dart';

// -----------------------------------------------------------------------------
// App colors, specific to the application
// -----------------------------------------------------------------------------

/// All the colors that are specific to the application in light mode.
const lightColors = (
  primary: Color(0xFFD9472A),
  onPrimary: Color(0xFFFFEBE7),
  secondary: Color(0xFFFFC800),
  onSecondary: Color(0xFF6D5B19),
  background: Color(0xFFF7F7F7),
  onBackground: Color(0xFF1D1C1C),
);

class AppColors {
  static const grey = Color(0xFFA79794);
}

// -----------------------------------------------------------------------------
// Theme tokens, shared by every screen
// -----------------------------------------------------------------------------

class ThemeColors {
  static Color primary(BuildContext context) =>
      Theme.of(context).colorScheme.primary;
  static Color onPrimary(BuildContext context) =>
      Theme.of(context).colorScheme.onPrimary;
  static Color secondary(BuildContext context) =>
      Theme.of(context).colorScheme.secondary;
  static Color onSecondary(BuildContext context) =>
      Theme.of(context).colorScheme.onSecondary;
  static Color background(BuildContext context) =>
      Theme.of(context).colorScheme.surface;
  static Color onBackground(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface;

  static const black = Color(0xFF000000);
  static const white = Color(0xFFFFFFFF);
  static const grey10 = Color.fromARGB(255, 230, 230, 230);
  static const grey20 = Color.fromARGB(255, 204, 204, 204);
  static const grey30 = Color.fromARGB(255, 178, 178, 178);
  static const grey40 = Color.fromARGB(255, 153, 153, 153);
  static const grey60 = Color.fromARGB(255, 102, 102, 102);
  static const grey80 = Color.fromARGB(255, 51, 51, 51);

  static const statusError = Color(0xFFF50A42);
  static const lightStatusError = Color(0xFFFDE6EE);
  static const statusWarning = Color(0xFFDD960D);
  static const lightStatusWarning = Color(0xFFFFFAE5);
  static const statusSuccess = Color(0xFF00966D);
  static const lightStatusSuccess = Color(0xFFEBFBF1);

  static const debug = Color(0xFF34C85A);
}

/// All sizes (height and width, paddings, margins).
class ThemeSizes {
  static EdgeInsets sym({double h = 0, double v = 0}) =>
      EdgeInsets.symmetric(horizontal: h, vertical: v);

  static const double xxxs = 2;
  static const double xxs = 4;
  static const double xs = 8;
  static const double s = 12;
  static const double m = 16;
  static const double l = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
}

extension ThemeSizesExtensions on double {
  EdgeInsets get asInsets => EdgeInsets.all(this);
}

extension ThemeInsetsExtensions on EdgeInsets {
  EdgeInsets get horizontalOnly => copyWith(top: 0, bottom: 0);
  EdgeInsets get verticalOnly => copyWith(right: 0, left: 0);
  EdgeInsets get leftOnly => copyWith(top: 0, right: 0, bottom: 0);
  EdgeInsets get topOnly => copyWith(left: 0, right: 0, bottom: 0);
  EdgeInsets get rightOnly => copyWith(top: 0, left: 0, bottom: 0);
  EdgeInsets get bottomOnly => copyWith(top: 0, left: 0, right: 0);
  EdgeInsets get withoutLeft => copyWith(left: 0);
  EdgeInsets get withoutTop => copyWith(top: 0);
  EdgeInsets get withoutRight => copyWith(right: 0);
  EdgeInsets get withoutBottom => copyWith(bottom: 0);
  EdgeInsets withLeft(double value) => copyWith(left: value);
  EdgeInsets withTop(double value) => copyWith(top: value);
  EdgeInsets withRight(double value) => copyWith(right: value);
  EdgeInsets withBottom(double value) => copyWith(bottom: value);
}

class ThemeRadius {
  static const xxs = Radius.circular(2);
  static const xs = Radius.circular(4);
  static const s = Radius.circular(8);
  static const m = Radius.circular(16);
  static const l = Radius.circular(32);
  static const xl = Radius.circular(40);
}

extension ThemeRadiusExtensions on Radius {
  BorderRadius get asBorderRadius => BorderRadius.all(this);
}

class ThemeFontSizes {
  static const double xxs = 10;
  static const double xs = 12;
  static const double s = 15;
  static const double m = 18;
  static const double l = 22;
  static const double xl = 27;
  static const double xxl = 32;
  static const double xxxl = 40;
}

class ThemeDurations {
  static const xxxs = Duration(milliseconds: 100);
  static const xxs = Duration(milliseconds: 200);
  static const xs = Duration(milliseconds: 400);
  static const s = Duration(seconds: 1);
  static const m = Duration(seconds: 2);
  static const l = Duration(seconds: 4);
  static const xl = Duration(seconds: 8);
}
