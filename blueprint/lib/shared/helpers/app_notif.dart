import 'package:flutter/material.dart';
import 'package:touchstone/core/theme/app_colors.dart';

class AppNotif {
  /// Returns true when the user confirmed, false when the popup was cancelled
  /// or dismissed.
  static Future<bool> showPopup({
    required BuildContext context,
    required String title,
    required Widget content,
    required String confirmButtonText,
    String? cancelButtonText,
    bool closePopup = true,
    bool dismissible = true,
    DialogThemeData? customDialogTheme,
    TextButtonThemeData? textButtonTheme,
  }) async {
    final userAnswer = await showDialog<bool>(
      context: context,
      barrierDismissible: dismissible && closePopup,
      builder: (context) {
        return Theme(
          data: Theme.of(context).copyWith(
            dialogTheme: customDialogTheme,
            textButtonTheme: textButtonTheme,
          ),
          child: AlertDialog(
            title: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: ThemeSizes.l,
              ),
            ),
            content: content,
            actions: [
              if (cancelButtonText != null)
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(
                    cancelButtonText,
                    style: const TextStyle(fontWeight: FontWeight.w300),
                  ),
                ),
              TextButton(
                onPressed: () {
                  if (closePopup) {
                    Navigator.of(context).pop(true);
                  }
                },
                child: Text(
                  confirmButtonText,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        );
      },
    );
    return userAnswer ?? false;
  }
}
