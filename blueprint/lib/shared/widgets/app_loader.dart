import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:touchstone/core/theme/app_colors.dart';

class AppLoader extends StatelessWidget {
  const AppLoader.small({super.key, this.color}) : _dimension = ThemeSizes.s;

  const AppLoader.regular({super.key, this.color}) : _dimension = ThemeSizes.xl;

  const AppLoader.big({super.key, this.color}) : _dimension = ThemeSizes.xxxl;

  final double _dimension;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _dimension,
      width: 2 * _dimension,
      child: SpinKitRing(
        color: color ?? ThemeColors.secondary(context),
        lineWidth: 2,
        size: _dimension,
      ),
    );
  }
}
