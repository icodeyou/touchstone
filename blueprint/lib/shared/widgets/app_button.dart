import 'package:flutter/material.dart';
import 'package:touchstone/core/theme/app_colors.dart';

enum ButtonType { primary, secondary }

enum IconPosition { left, right }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.buttonType,
    required this.onPressed,
    required this.label,
    this.icon,
    this.padding,
    this.fontSize,
    this.color,
    this.fontColor,
    this.radius,
    this.thickness,
    this.outlineColor,
    this.backgroundColor,
    this.iconPosition = IconPosition.left,
    this.expand = false,
  });

  const AppButton.primary({
    super.key,
    required this.onPressed,
    this.icon,
    this.label,
    this.padding,
    this.fontSize,
    this.color,
    this.fontColor,
    this.radius,
    this.iconPosition = IconPosition.left,
    this.expand = false,
  }) : buttonType = ButtonType.primary,
       thickness = null,
       outlineColor = null,
       backgroundColor = null;

  const AppButton.secondary({
    super.key,
    required this.onPressed,
    this.icon,
    this.label,
    this.padding,
    this.fontSize,
    this.color,
    this.fontColor,
    this.radius,
    this.thickness,
    this.outlineColor,
    this.backgroundColor,
    this.iconPosition = IconPosition.left,
    this.expand = false,
  }) : buttonType = ButtonType.secondary;

  final IconData? icon;
  final String? label;
  final EdgeInsetsGeometry? padding;
  final double? fontSize;
  final void Function()? onPressed;
  final ButtonType buttonType;
  final IconPosition iconPosition;
  final Color? color;
  final Color? fontColor;
  final BorderRadius? radius;
  final double? thickness;
  final Color? outlineColor;
  final Color? backgroundColor;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final label = this.label;
    final isDisabled = onPressed == null;
    final onButtonPress = isDisabled ? null : onPressed;

    final direction =
        (label == null || icon == null || iconPosition == IconPosition.left)
        ? TextDirection.ltr
        : TextDirection.rtl;

    final foregroundColor = switch (buttonType) {
      ButtonType.primary =>
        color == null
            ? ThemeColors.onPrimary(context)
            : fontColor ?? ThemeColors.white,
      ButtonType.secondary => color ?? ThemeColors.primary(context),
    };

    final buttonRadius = radius ?? ThemeRadius.s.asBorderRadius;

    final style = switch (buttonType) {
      ButtonType.primary => ElevatedButton.styleFrom(
        overlayColor: Colors.white,
        backgroundColor: color ?? ThemeColors.primary(context),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: buttonRadius),
      ),
      ButtonType.secondary => OutlinedButton.styleFrom(
        overlayColor: ThemeColors.primary(context),
        elevation: 0,
        backgroundColor: backgroundColor ?? Colors.transparent,
        side: BorderSide(
          width: thickness ?? 1,
          color: outlineColor ?? foregroundColor,
        ),
        shape: RoundedRectangleBorder(borderRadius: buttonRadius),
      ),
    };

    final buttonIcon = icon == null ? null : Icon(icon, color: foregroundColor);

    final buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (buttonIcon != null) buttonIcon,
        if (buttonIcon != null && label != null)
          const SizedBox(width: ThemeSizes.s),
        if (label != null)
          Flexible(
            fit: expand ? FlexFit.tight : FlexFit.loose,
            child: Padding(
              padding:
                  padding ??
                  const EdgeInsets.symmetric(
                    horizontal: ThemeSizes.s,
                    vertical: ThemeSizes.s,
                  ),
              child: AppText(
                label,
                textAlign: TextAlign.center,
                fontSize: fontSize ?? ThemeSizes.l,
                fontWeight: FontWeight.w600,
                color: foregroundColor,
              ),
            ),
          ),
      ],
    );

    return Directionality(
      textDirection: direction,
      child: switch (buttonType) {
        ButtonType.primary => ElevatedButton(
          style: style,
          onPressed: onButtonPress,
          child: buttonChild,
        ),
        ButtonType.secondary => OutlinedButton(
          style: style,
          onPressed: onButtonPress,
          child: buttonChild,
        ),
      },
    );
  }
}
