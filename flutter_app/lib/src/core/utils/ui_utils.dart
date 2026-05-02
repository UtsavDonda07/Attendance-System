import 'package:flutter/material.dart';
import '../constants/app_strings.dart';

class UIUtils {
  /// Shows a common error snackbar with an optional retry callback.
  static void showErrorSnackBar({
    required BuildContext context,
    required String message,
    VoidCallback? onRetry,
    String retryLabel = AppStrings.retry,
    Duration duration = const Duration(seconds: 4),
    Color? backgroundColor,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor ?? Colors.red.shade700,
        behavior: SnackBarBehavior.fixed,
        duration: duration,
        action: onRetry != null
            ? SnackBarAction(
                label: retryLabel,
                textColor: Colors.white,
                onPressed: onRetry,
              )
            : null,
      ),
    );
  }

}
