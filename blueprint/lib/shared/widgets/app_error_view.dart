import 'package:flutter/material.dart';
import 'package:touchstone/core/theme/app_colors.dart';

class AppErrorView extends StatelessWidget {
  const AppErrorView({
    required this.errorTitle,
    required this.errorMessage,
    this.red = false,
    this.retryButton,
    super.key,
  });

  final String errorTitle;
  final String errorMessage;
  final bool red;
  final ({String label, VoidCallback callback})? retryButton;

  @override
  Widget build(BuildContext context) {
    final retryButton = this.retryButton;
    final color = red
        ? ThemeColors.statusError
        : ThemeColors.onBackground(context);
    return Center(
      child: Padding(
        padding: ThemeSizes.m.asInsets,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: ThemeSizes.m,
          children: [
            AppText.l(errorTitle, bold: true, color: color),
            AppText.m(errorMessage, color: color),
            const Gap(ThemeSizes.m),
            if (retryButton != null)
              AppButton.primary(
                label: retryButton.label,
                onPressed: retryButton.callback,
              ),
          ],
        ),
      ),
    );
  }
}
