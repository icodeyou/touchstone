import 'dart:math';

import 'package:flutter/material.dart';
import 'package:touchstone/core/theme/app_colors.dart';

/// Scales text with the screen width, normalised to a 430-wide iPhone.
class Scale {
  static double value(BuildContext context, {double minTextScaleFactor = 0}) {
    final width = MediaQuery.of(context).size.width;
    const nominalWidth = 430;
    final factor = width / nominalWidth;
    return max(minTextScaleFactor, factor);
  }
}

class AppText extends StatelessWidget {
  const AppText(
    this.text, {
    super.key,
    required this.fontSize,
    this.fontFamily,
    this.bold = false,
    this.italic = false,
    this.scaleText = true,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.textDecoration,
  }) : assert(
         !bold || fontWeight == null,
         'If bold is set to true, fontWeight must be null',
       ),
       assert(
         !italic || fontStyle == null,
         'If italic is set to true, fontStyle must be null',
       );

  const AppText.xxs(
    this.text, {
    super.key,
    this.fontFamily,
    this.bold = false,
    this.italic = false,
    this.scaleText = true,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.textDecoration,
  }) : fontSize = ThemeFontSizes.xxs;

  const AppText.xs(
    this.text, {
    super.key,
    this.fontFamily,
    this.bold = false,
    this.italic = false,
    this.scaleText = true,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.textDecoration,
  }) : fontSize = ThemeFontSizes.xs;

  const AppText.s(
    this.text, {
    super.key,
    this.fontFamily,
    this.bold = false,
    this.italic = false,
    this.scaleText = true,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.textDecoration,
  }) : fontSize = ThemeFontSizes.s;

  const AppText.m(
    this.text, {
    super.key,
    this.fontFamily,
    this.bold = false,
    this.italic = false,
    this.scaleText = true,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.textDecoration,
  }) : fontSize = ThemeFontSizes.m;

  const AppText.l(
    this.text, {
    super.key,
    this.fontFamily,
    this.bold = false,
    this.italic = false,
    this.scaleText = true,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.textDecoration,
  }) : fontSize = ThemeFontSizes.l;

  const AppText.xl(
    this.text, {
    super.key,
    this.fontFamily,
    this.bold = false,
    this.italic = false,
    this.scaleText = true,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.textDecoration,
  }) : fontSize = ThemeFontSizes.xl;

  const AppText.xxl(
    this.text, {
    super.key,
    this.fontFamily,
    this.bold = false,
    this.italic = false,
    this.scaleText = true,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.textDecoration,
  }) : fontSize = ThemeFontSizes.xxl;

  const AppText.xxxl(
    this.text, {
    super.key,
    this.fontFamily,
    this.bold = false,
    this.italic = false,
    this.scaleText = true,
    this.textAlign,
    this.softWrap,
    this.overflow,
    this.maxLines,
    this.color,
    this.fontWeight,
    this.fontStyle,
    this.textDecoration,
  }) : fontSize = ThemeFontSizes.xxxl;

  final String text;
  final double fontSize;
  final bool bold;
  final bool italic;
  final bool scaleText;
  final TextAlign? textAlign;
  final bool? softWrap;
  final TextOverflow? overflow;
  final int? maxLines;
  final Color? color;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final TextDecoration? textDecoration;
  final String? fontFamily;

  @override
  Widget build(BuildContext context) {
    final overflow = (this.overflow == null && maxLines != null)
        ? TextOverflow.ellipsis
        : this.overflow;

    return Text(
      text,
      textAlign: textAlign,
      softWrap: softWrap,
      overflow: overflow,
      textHeightBehavior: const TextHeightBehavior(
        leadingDistribution: TextLeadingDistribution.even,
      ),
      maxLines: maxLines,
      textScaler: scaleText ? TextScaler.linear(Scale.value(context)) : null,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontFamily: fontFamily,
        fontWeight: bold ? FontWeight.bold : fontWeight,
        fontStyle: italic ? FontStyle.italic : fontStyle,
        decoration: textDecoration,
      ),
    );
  }
}
